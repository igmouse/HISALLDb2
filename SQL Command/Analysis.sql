select * from PBM_CMP where pb_cmp_cd='16';

select * from v_fin_ip_search_rpt1_1 where ip_cmp_cd ='16' and ip_dischr_sts_cd='' order by ip_adn_to_ward_des, ip_an;


select * from v_fin_ip_search_rpt1_1 where ip_cmp_cd = '16' and ip_dischr_sts_cd='' order by ip_adn_to_ward_des, ip_an;

select * from v_detail_summary1 where pb_cmp_cd='16' and ip_an='2013000079' order by fn_cd;


select * from PBM_CMP where pb_cmp_cd='17';

select * from v_fin_ip_search_rpt1_1 where ip_cmp_cd ='17' and ip_dischr_sts_cd='' order by ip_adn_to_ward_des, ip_an;


select * from v_fin_ip_search_rpt1_1 where ip_cmp_cd = '17' and ip_dischr_sts_cd='' order by ip_adn_to_ward_des, ip_an;

select * from v_detail_summary1 where pb_cmp_cd='17' and ip_an='2013000079' order by fn_cd;


select * from syscat.views where viewname='V_DETAIL_SUMMARY1'


select * from syscat.views where viewname='V_DETAIL_SUMMARY'

select * from FNT_RECEPT_HEAD

CREATE view v_detail_summary
    (
        pb_cmp_cd,
        ip_an,
        fn_doc_no,
        fn_cd,
        fn_doc_type,
        fn_desthi,
        paid,
        disc
    ) AS
SELECT
    a.pb_cmp_cd,
    a.ip_an,
    b.fn_doc_no,
    b.fn_cd,
    b.fn_doc_type,
    c.fn_desthi,
    sum(b.fn_paid_amt) AS paid,
    sum(b.fn_disc_amt) AS disc
FROM FNT_RECEPT_HEAD a
LEFT JOIN
    FNT_RECEPT_DETAIL b ON(b.pb_cmp_cd=a.pb_cmp_cd
    AND a.FN_DOC_NO=b.fn_doc_no
    AND a.FN_DOC_TYPE=b.fn_doc_type)
LEFT JOIN
    FNM_CODE c ON(c.fn_cd=b.fn_cd)
WHERE --a.pb_cmp_cd='17' and a.ip_an='2010000237' and
    a.FN_PAY_STS=''
    AND a.FN_DOC_TYPE in ('001', '002', '003')
GROUP BY a.pb_cmp_cd,
    a.ip_an,
    b.fn_doc_no,
    b.fn_cd,
    b.fn_doc_type,
    c.fn_desthi

CREATE view v_detail_summary1
    (
        pb_cmp_cd,
        ip_an,
        fn_cd,
        fn_desthi,
        paid,
        disc
    ) AS
SELECT
    pb_cmp_cd,
    ip_an,
    fn_cd,
    fn_desthi,
    sum(paid) AS paid,
    sum(disc) AS disc
FROM v_detail_summary --where pb_cmp_cd='17' and ip_an='2010000237'
GROUP BY pb_cmp_cd,
    ip_an,
    fn_cd,
    fn_desthi
    
    
select * from LBM_CODE where

select * from syscat.views where viewname='IPD_CLAIM_SERVICE'

select * from ipd_claim_service where an='2015011288' and CompanyCode='1'


select * from FNT_RECEPT_HEAD where pb_cmp_cd='1' and ip_an='2015011288'

update FNT_RECEPT_HEAD set fn_pay_cd='ฉ' where pb_cmp_cd='1' and ip_an='2015011288';

select * from ipt_visit where ip_cmp_cd='1' and ip_an='2015011288'

CREATE view ipd_claim_service
    (
        companycode,
        an,
        Code,
        Description,
        Amount
    ) AS
    
    
SELECT
    IPT_VISIT.IP_CMP_CD AS companycode,
    IPT_VISIT.IP_AN AS an,
    FNM_EXPEND_GRP3.FN_EXPGRP3_CD AS Code,
    FNM_EXPEND_GRP3.FN_EXPGRP3_DES AS Description,
    sum(FNT_RECEPT_DETAIL.FN_PAID_AMT) AS Amount
FROM FNM_CODE,
    FNM_PAY,
    FNT_RECEPT_DETAIL,
    FNT_RECEPT_HEAD,
    FNM_EXPEND_GRP3,
    OPM_PT,
    OPM_PT_LOCAL,
    FNM_EXPEND_GRP1,
    FNM_EXPEND_GRP2,
    IPT_VISIT
WHERE
    IPT_VISIT.IP_CMP_CD = '1' and
    IPT_VISIT.IP_AN = '2015011288' and
    (
        FNT_RECEPT_DETAIL.PB_CMP_CD = FNT_RECEPT_HEAD.PB_CMP_CD
        AND FNT_RECEPT_DETAIL.FN_DOC_NO = FNT_RECEPT_HEAD.FN_DOC_NO
        AND FNT_RECEPT_DETAIL.FN_DOC_TYPE = FNT_RECEPT_HEAD.FN_DOC_TYPE
        AND FNM_CODE.FN_CD = FNT_RECEPT_DETAIL.FN_CD
        AND FNM_CODE.FN_EXPGRP3_CD = FNM_EXPEND_GRP3.FN_EXPGRP3_CD
        AND FNM_PAY.FN_PAY_CD = FNT_RECEPT_HEAD.FN_PAY_CD
        AND OPM_PT.OP_HN = OPM_PT_LOCAL.OP_HN
        AND FNT_RECEPT_HEAD.PB_CMP_CD = OPM_PT_LOCAL.PB_CMP_CD
        AND FNT_RECEPT_HEAD.OP_HN = OPM_PT_LOCAL.OP_HN
        AND FNM_CODE.FN_EXPGRP1_CD = FNM_EXPEND_GRP1.FN_EXPGRP1_CD
        AND FNM_CODE.FN_EXPGRP2_CD = FNM_EXPEND_GRP2.FN_EXPGRP2_CD
        AND FNT_RECEPT_HEAD.IP_AN = IPT_VISIT.IP_AN
        AND FNT_RECEPT_HEAD.PB_CMP_CD = IPT_VISIT.IP_CMP_CD
    )
    --AND
    --( --(
        --            FNT_RECEPT_HEAD.IP_AN = '2012000736'
        --        )
        --        AND
        --        (
        --            FNT_RECEPT_DETAIL.PB_CMP_CD = '1'
        --        )
        --        AND
        --(
            --FNT_RECEPT_HEAD.FN_PAY_STS <> 'CANCEL'
        --)
        --AND
        --(
        --    IPT_VISIT.IP_DISCHR_DATE IS NOT NULL
        --)
    --)
GROUP BY IPT_VISIT.IP_CMP_CD,
    IPT_VISIT.IP_AN,
    FNM_EXPEND_GRP3.FN_EXPGRP3_CD,
    FNM_EXPEND_GRP3.FN_EXPGRP3_DES
    
select * from opm_pt where  2016013101;

select * from opt_assign where pb_cmp_cd='1' and op_hn='2016013101' and op_vt_date='2016-02-06'

select * from opt_visit where pb_cmp_cd='1' and op_hn='2016013101' and op_vt_date='2016-02-06'

update opt_visit set op_vt_sts='' where pb_cmp_cd='1' and op_hn='2016013101' and op_vt_date='2016-02-06'

update opt_assign set ad_sts='', op_asgn_fn_sts='' where pb_cmp_cd='1' and op_hn='2016013101' and op_vt_date='2016-02-06'

select * from ipt_visit where ip_cmp_cd='1' and ip_an='2016001168';

update ipt_visit set show_sts='Y' where ip_cmp_cd='1' and ip_an='2016001168';

select * from PBM_CMP

select * from FNT_RECEPT_HEAD where pb_cmp_cd='1' and

select * from FNT_RECEPT_HEAD where pb_cmp_cd='16' and fn_doc_date>='2013-12-02'

select * from syscat.views where viewname='VISITSLIP'

select '70?? 2????? 11???' as Ages, a.* from VisitSlip a where a.pb_cmp_cd='1' and a.op_hn='00000155' and a.op_vt_date='2016-02-10 00:00:00' and a.op_vt_no=3 and a.op_asgn_date='2016-02-10 00:00:00' and a.op_asgn_no=3


CREATE view VisitSlip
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
        op_hn_local,
        Ages,
        op_pdf,
        op_name,
        op_sname,
        OP_PRIVATE_STS,
        userName,
        fn_pay_des,
        fn_pay_des2,
        fn_pay_des3,
        op_birth
    ) AS
    
select * from syscat.functions where funcname='F_AGES'

create function F_AGES(idate timestamp)
returns varchar(100)
begin atomic
  declare A, B, C varchar(30);
  --declare m, mm, y, yy, d, dd, mmm, hhh, sss, temp, i, j int;
  declare temp int;
  declare cdate, fdate timestamp;
  Set temp = timestampdiff(256, char(current timestamp-idate));
  set fdate = idate + temp years;
  set A=trim(char(temp))||' ?? ';
  set temp = timestampdiff(64, char(current timestamp-fdate));
  if temp>0 then
    set A=A||trim(char(temp))||' ????? ';
  end if;
  SET B = trim(char(year(current date)))||'-'||trim(char(month(current date)))||'-'||trim(char(day(fdate)))||' 00:00:00';
  if date(b)!=date(current date) then
    SET B = trim(char(year(current date)))||'-'||trim(char(month(current date-1 month)))||'-'||trim(char(day(fdate)))||' 00:00:00';
    SET temp = timestampdiff(16, char(current timestamp-timestamp(B)));
    if temp>30 then
	  set temp=temp-30;
	end if;
    set A=A||trim(char(temp))||' ???';
  end if;
  return A;
end

CREATE view VisitSlip1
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
        op_hn_local,
        --Ages,
        op_pdf,
        op_name,
        op_sname,
        OP_PRIVATE_STS,
        userName,
        fn_pay_des,
        fn_pay_des2,
        fn_pay_des3,
        op_birth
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
    CONVERTHN(c.op_hn_local) AS op_hn_local,
    --f_ages(b.op_birth) AS Ages,
    b.pb_pfx_des,
    (b.pb_pfx_des||'  '|| b.op_name) as op_name,
    b.op_sname,
    a.OP_PRIVATE_STS,
    GetUser(a.pb_cmp_cd, a.PB_USER_CREATE) as userName,
    GetPay(b.fn_pay_cd) as fn_pay_des,
    GetPay(b.fn_pay_cd2) as fn_pay_des2,
    GetPay(b.fn_pay_cd3) as fn_pay_des3,
    b.op_birth
FROM OPT_ASSIGN a
LEFT JOIN
    opm_pt b ON(a.OP_HN=b.op_hn)
LEFT JOIN
    opm_pt_local c ON(a.PB_CMP_CD=c.PB_CMP_CD
    AND a.OP_HN=c.op_hn)
    
where
a.pb_cmp_cd='1' and a.op_hn='00000155' and a.op_vt_date='2016-02-10 00:00:00' and a.op_vt_no=3 and a.op_asgn_date='2016-02-10 00:00:00' and a.op_asgn_no=3


select sum(fn_amt) from fnt_ip_keep where pb_cmp_cd='2' and ip_an='2014000023'

select fn_doc_no from FNT_RECEPT_HEAD where pb_cmp_cd='2' and ip_an='2014000023'

select sum(fn_pay) from FNT_RECEPT_DETAIL_IPD where pb_cmp_cd='2' and ip_an='2014000023'


select * from FNT_RECEPT_DETAIL where pb_cmp_cd='2' and fn_doc_no='2014002006'

select sum(fn_pay) from FNT_RECEPT_DETAIL_IPD where pb_cmp_cd='2' and ip_an='2011000338' and

select * from FNT_RECEPT_DETAIL_IPD where pb_cmp_cd='2' and ip_an='2011000338' and fn_

select sum(fn_paid_amt) from FNT_RECEPT_DETAIL where pb_cmp_cd='2' and fn_doc_no in (
 '2014002006',
'2014002982',
'2014003883',
'2014004722',
'2014005514',
'2014006282',
'2014007078',
'2014007757',
'2014008393',
'2014009058',
'2015000192',
'2015000939',
'2015001816',
'2015002602',
'2015003363',
'2015004257',
'2015005162',
'2015005820',
'2015006668',
'2015007410',
'2015008153',
'2015008913',
'2016000201',
'2016001050')

select * from syscat.views where viewname='FIN_IP_SEARCH_RPT1'

--drop view fin_ip_search_rpt1;

-- drop view v_fin_ip_search_rpt1_1

CREATE view fin_ip_search_rpt1
    (
        ip_cmp_cd,
        ip_an,
        op_hn,
        op_hn_local,
        op_vt_no,
        op_vt_date,
        OP_ASGN_DATE,
        OP_ASGN_NO,
        ptname,
        op_name,
        op_sname,
        fn_pay_cd,
        show_sts,
        fn_pay_des,
        fn_pay,
        fn_disc_amt,
        fn_paid_amt,
        fn_deposit_amt,
        fn_paid_deposit,
        ip_dischr_sts_cd,
        dischr_sts,
        dr_name,
        ip_adm_to_rm,
        ip_adm_datetime,
        ip_att_dr1,
        ip_adn_to_ward_des,
        IP_DISCHR_DATE,
        IP_DISCHR_DATE_CHAR
    ) AS
SELECT
    a.ip_cmp_cd,
    a.ip_an,
    a.op_hn,
    f.op_hn_local,
    a.op_vt_no,
    a.op_vt_date,
    a.OP_ASGN_DATE,
    a.OP_ASGN_NO,
    (c.pb_pfx_des||' '||c.op_name||' '||c.op_sname) AS ptname,
    c.op_name,
    c.op_sname,
    a.fn_pay_cd,
    a.show_sts,
    e.fn_pay_des,
    round( (
    CASE
        WHEN sum(g.fn_amt+g.fn_servchr_amt-g.fn_disc_amt) is null
        THEN 0
        ELSE sum(g.fn_amt+g.fn_servchr_amt-g.fn_disc_amt)
    END
    ), 0) AS fn_pay,
    (select (CASE
            WHEN (SUM(FNT_RECEPT_DETAIL_IPD.FN_DISC_AMT) IS NULL)
            THEN 0.00
            ELSE SUM(FNT_RECEPT_DETAIL_IPD.FN_DISC_AMT)
            END)
        from FNT_RECEPT_DETAIL_IPD where
        (FNT_RECEPT_DETAIL_IPD.PB_CMP_CD=a.IP_CMP_CD
        and FNT_RECEPT_DETAIL_IPD.IP_AN=a.ip_an
        and FNT_RECEPT_DETAIL_IPD.FN_STS<>'CANCEL'
        AND FNT_RECEPT_DETAIL_IPD.FN_DOC_TYPE<>'006')
    ) AS fn_disc_amt,
    (select (CASE
            WHEN (SUM(FNT_RECEPT_DETAIL_IPD.FN_PAY) IS NULL)
            THEN 0.00
            ELSE SUM(FNT_RECEPT_DETAIL_IPD.FN_PAY)
            END)
        from FNT_RECEPT_DETAIL_IPD where
        (FNT_RECEPT_DETAIL_IPD.PB_CMP_CD=a.IP_CMP_CD
        and FNT_RECEPT_DETAIL_IPD.IP_AN=a.ip_an
        and FNT_RECEPT_DETAIL_IPD.FN_STS<>'CANCEL'
        AND FNT_RECEPT_DETAIL_IPD.FN_DOC_TYPE<>'006')
    ) AS FN_PAID_AMT,
    --(
--    SELECT
--        (
--        CASE
--            WHEN (sum(FNT_RECEPT_DETAIL.fn_disc_amt) is null)
--            THEN 0.00
--            ELSE sum(FNT_RECEPT_DETAIL.fn_disc_amt)
--        END
--        )
--    FROM fnt_recept_head
--    LEFT JOIN
--        FNT_RECEPT_DETAIL ON (FNT_RECEPT_DETAIL.pb_cmp_cd=fnt_recept_head.pb_cmp_cd
--        AND FNT_RECEPT_DETAIL.fn_doc_type=fnt_recept_head.fn_doc_type
--        AND FNT_RECEPT_DETAIL.fn_doc_no=fnt_recept_head.fn_doc_no
--        AND fnt_recept_head.fn_pay_sts<>'CANCEL' )
--    WHERE fnt_recept_head.PB_CMP_CD=g.PB_CMP_CD
--        AND fnt_recept_head.IP_AN=g.ip_an
--        AND fnt_recept_head.FN_DOC_TYPE<>'006'
--    ) AS fn_disc_amt,
--    (
--    SELECT
--        (
--        CASE
--            WHEN (sum(FNT_RECEPT_DETAIL.fn_paid_amt) is null)
--            THEN 0.00
--            ELSE sum(FNT_RECEPT_DETAIL.fn_paid_amt)
--        END
--        )
--    FROM fnt_recept_head
--    LEFT JOIN
--        FNT_RECEPT_DETAIL ON (FNT_RECEPT_DETAIL.pb_cmp_cd=fnt_recept_head.pb_cmp_cd
--        AND FNT_RECEPT_DETAIL.fn_doc_type=fnt_recept_head.fn_doc_type
--        AND FNT_RECEPT_DETAIL.fn_doc_no=fnt_recept_head.fn_doc_no
--        AND fnt_recept_head.fn_pay_sts<>'CANCEL')
--    WHERE fnt_recept_head.PB_CMP_CD=g.PB_CMP_CD
--        AND fnt_recept_head.IP_AN=g.ip_an
--        AND fnt_recept_head.FN_DOC_TYPE<>'006'
--    ) AS fn_paid_amt,
    (
    SELECT
        (
        CASE
            WHEN sum(fn_deposit_amt) is null
            THEN 0
            ELSE sum(fn_deposit_amt)
        END
        )
    FROM fnt_detail_deposit
    WHERE fn_deposit_no=z.fn_deposit_no
        AND pb_cmp_cd=a.ip_cmp_cd
    ) AS fn_deposit_amt,
    (
    SELECT
        (
        CASE
            WHEN sum(fn_deposit_amt) is null
            THEN 0
            ELSE sum(fn_deposit_amt)
        END
        )
    FROM fnt_pay_deposit
    WHERE fn_deposit_no=z.fn_deposit_no
        AND pb_cmp_cd=a.ip_cmp_cd
        AND fn_deposit_sts=''
    ) AS fn_paid_deposit,
    a.ip_dischr_sts_cd,
    (
    CASE a.ip_dischr_sts_cd
        WHEN ''
        THEN 'คนใข้นอน'
        ELSE 'Discharge'
    END
    ) AS dischr_sts,
    (v.pb_pfx_des||' '||v.em_name||'  '||v.em_sname) AS dr_name,
    a.ip_adm_to_rm,
    (char(a.ip_adm_date, local)||'  '||char(a.ip_adm_time, local)) AS ip_adm_datetime,
    a.ip_att_dr1, --a.IP_CMP_CD,
    l.ip_ward_des,
    a.IP_DISCHR_DATE,
    char(a.IP_DISCHR_DATE, local) AS IP_DISCHR_DATE_CHAR -- a.IP_DISCHR_DATE
FROM ipt_visit a
LEFT JOIN
    fnt_ip_keep g ON(g.pb_cmp_cd=a.ip_cmp_cd
    AND g.ip_an=a.ip_an)
LEFT JOIN
    fnt_head_deposit z ON(z.op_hn=a.op_hn
    AND z.ip_an=a.ip_an
    AND a.IP_CMP_CD=z.pb_cmp_cd
    AND z.fn_deposit_sts='')
INNER JOIN
    opm_pt_local f ON (f.pb_cmp_cd=a.ip_cmp_cd
    AND f.op_hn=a.op_hn)
INNER JOIN
    opm_pt c ON(a.op_hn=c.op_hn)
LEFT JOIN
    fnm_pay e ON(e.fn_pay_cd=a.fn_pay_cd)
LEFT JOIN
    emm_employee v ON(v.em_cmp_cd=a.ip_att_dr1_cmp_cd
    AND v.em_cd=a.ip_att_dr1 )
LEFT JOIN
    ipm_ward l ON (l.pb_cmp_cd=a.IP_CMP_CD
    AND l.ip_ward_cd=a.IP_ADM_TO_WARD)
GROUP BY a.ip_cmp_cd,
    a.ip_an,
    a.op_hn,
    f.op_hn_local,
    a.op_vt_no,
    a.op_vt_date,
    a.OP_ASGN_DATE,
    a.OP_ASGN_NO,
    c.pb_pfx_des,
    c.op_name,
    c.op_sname,
    g.pb_cmp_cd,
    g.ip_an,
    a.fn_pay_cd,
    a.show_sts,
    e.fn_pay_des,
    a.ip_dischr_sts_cd,
    z.fn_deposit_no,
    v.pb_pfx_des,
    v.em_name,
    v.em_sname,
    a.ip_adm_to_rm,
    a.ip_adm_date,
    a.ip_adm_time,
    a.ip_att_dr1,
    a.IP_CMP_CD,
    l.ip_ward_des,
    a.IP_DISCHR_DATE


fin_ip_search_rpt1

drop view fin_ip_search_rpt_TEST



CREATE view fin_ip_search_rpt_TEST
    (
        ip_cmp_cd,
        ip_an,
        op_hn,
        op_hn_local,
        op_vt_no,
        op_vt_date,
        OP_ASGN_DATE,
        OP_ASGN_NO,
        ptname,
        op_name,
        op_sname,
        fn_pay_cd,
        show_sts,
        fn_pay_des,
        fn_pay,
        fn_disc_amt,
        fn_paid_amt,
        fn_deposit_amt,
        fn_paid_deposit,
        ip_dischr_sts_cd,
        dischr_sts,
        dr_name,
        ip_adm_to_rm,
        ip_adm_datetime,
        ip_att_dr1,
        ip_adn_to_ward_des,
        IP_DISCHR_DATE,
        IP_DISCHR_DATE_CHAR
    ) AS
SELECT
    a.ip_cmp_cd,
    a.ip_an,
    a.op_hn,
    f.op_hn_local,
    a.op_vt_no,
    a.op_vt_date,
    a.OP_ASGN_DATE,
    a.OP_ASGN_NO,
    (c.pb_pfx_des||' '||c.op_name||' '||c.op_sname) AS ptname,
    c.op_name,
    c.op_sname,
    a.fn_pay_cd,
    a.show_sts,
    e.fn_pay_des,
    round( (
    CASE
        WHEN sum(g.fn_amt+g.fn_servchr_amt-g.fn_disc_amt) is null
        THEN 0
        ELSE sum(g.fn_amt+g.fn_servchr_amt-g.fn_disc_amt)
    END
    ), 0) AS fn_pay,
    (select (CASE
            WHEN (SUM(FNT_RECEPT_DETAIL_IPD.FN_DISC_AMT) IS NULL)
            THEN 0.00
            ELSE SUM(FNT_RECEPT_DETAIL_IPD.FN_DISC_AMT)
            END)
        from FNT_RECEPT_DETAIL_IPD where
        (FNT_RECEPT_DETAIL_IPD.PB_CMP_CD=a.IP_CMP_CD
        and FNT_RECEPT_DETAIL_IPD.IP_AN=a.ip_an
        and FNT_RECEPT_DETAIL_IPD.FN_STS<>'CANCEL'
        AND FNT_RECEPT_DETAIL_IPD.FN_DOC_TYPE<>'006')
    ) AS fn_disc_amt,
    --(
    --SELECT
--        (
--        CASE
--            WHEN (SUM(FNT_RECEPT_DETAIL.FN_DISC_AMT) IS NULL)
--            THEN 0.00
--            ELSE SUM(FNT_RECEPT_DETAIL.FN_DISC_AMT)
--        END
--        )
--    FROM FNT_RECEPT_HEAD
--    LEFT JOIN
--        FNT_RECEPT_DETAIL ON (FNT_RECEPT_DETAIL.PB_CMP_CD=FNT_RECEPT_HEAD.PB_CMP_CD
--        AND FNT_RECEPT_DETAIL.FN_DOC_TYPE=FNT_RECEPT_HEAD.FN_DOC_TYPE
--        AND FNT_RECEPT_DETAIL.FN_DOC_NO=FNT_RECEPT_HEAD.FN_DOC_NO
--        AND FNT_RECEPT_HEAD.FN_PAY_STS<>'CANCEL' )
--    WHERE FNT_RECEPT_HEAD.PB_CMP_CD=G.PB_CMP_CD
--        AND FNT_RECEPT_HEAD.IP_AN=G.IP_AN
--        AND FNT_RECEPT_HEAD.FN_DOC_TYPE<>'006'
--    ) AS FN_DISC_AMT,
    --(
--    SELECT
--        (
--        CASE
--            WHEN (SUM(FNT_RECEPT_DETAIL.FN_PAID_AMT) IS NULL)
--            THEN 0.00
--            ELSE SUM(FNT_RECEPT_DETAIL.FN_PAID_AMT)
--        END
--        )
--    FROM FNT_RECEPT_HEAD
--    LEFT JOIN
--        FNT_RECEPT_DETAIL ON (FNT_RECEPT_DETAIL.PB_CMP_CD=FNT_RECEPT_HEAD.PB_CMP_CD
--        AND FNT_RECEPT_DETAIL.FN_DOC_TYPE=FNT_RECEPT_HEAD.FN_DOC_TYPE
--        AND FNT_RECEPT_DETAIL.FN_DOC_NO=FNT_RECEPT_HEAD.FN_DOC_NO
--        AND FNT_RECEPT_DETAIL.FN_DOC_DATE=FNT_RECEPT_HEAD.FN_DOC_DATE
--        AND FNT_RECEPT_HEAD.FN_PAY_STS<>'CANCEL')
--    WHERE FNT_RECEPT_HEAD.PB_CMP_CD=G.PB_CMP_CD
--        AND FNT_RECEPT_HEAD.IP_AN=G.IP_AN
--        AND FNT_RECEPT_HEAD.FN_DOC_TYPE<>'006'
--    ) AS FN_PAID_AMT,
    (select (CASE
            WHEN (SUM(FNT_RECEPT_DETAIL_IPD.FN_PAY) IS NULL)
            THEN 0.00
            ELSE SUM(FNT_RECEPT_DETAIL_IPD.FN_PAY)
            END)
        from FNT_RECEPT_DETAIL_IPD where
        (FNT_RECEPT_DETAIL_IPD.PB_CMP_CD=a.IP_CMP_CD
        and FNT_RECEPT_DETAIL_IPD.IP_AN=a.ip_an
        and FNT_RECEPT_DETAIL_IPD.FN_STS<>'CANCEL'
        AND FNT_RECEPT_DETAIL_IPD.FN_DOC_TYPE<>'006')
    ) AS FN_PAID_AMT,
    (
    SELECT
        (
        CASE
            WHEN sum(fn_deposit_amt) is null
            THEN 0
            ELSE sum(fn_deposit_amt)
        END
        )
    FROM fnt_detail_deposit
    WHERE fn_deposit_no=z.fn_deposit_no
        AND pb_cmp_cd=a.ip_cmp_cd
    ) AS fn_deposit_amt,
    (
    SELECT
        (
        CASE
            WHEN sum(fn_deposit_amt) is null
            THEN 0
            ELSE sum(fn_deposit_amt)
        END
        )
    FROM fnt_pay_deposit
    WHERE fn_deposit_no=z.fn_deposit_no
        AND pb_cmp_cd=a.ip_cmp_cd
        AND fn_deposit_sts=''
    ) AS fn_paid_deposit,
    a.ip_dischr_sts_cd,
    (
    CASE a.ip_dischr_sts_cd
        WHEN ''
        THEN 'คนใข้นอน'
        ELSE 'Discharge'
    END
    ) AS dischr_sts,
    (v.pb_pfx_des||' '||v.em_name||'  '||v.em_sname) AS dr_name,
    a.ip_adm_to_rm,
    (char(a.ip_adm_date, local)||'  '||char(a.ip_adm_time, local)) AS ip_adm_datetime,
    a.ip_att_dr1, --a.IP_CMP_CD,
    l.ip_ward_des,
    a.IP_DISCHR_DATE,
    char(a.IP_DISCHR_DATE, local) AS IP_DISCHR_DATE_CHAR -- a.IP_DISCHR_DATE
FROM ipt_visit a
LEFT JOIN
    fnt_ip_keep g ON(g.pb_cmp_cd=a.ip_cmp_cd
    AND g.ip_an=a.ip_an)
LEFT JOIN
    fnt_head_deposit z ON(z.op_hn=a.op_hn
    AND z.ip_an=a.ip_an
    AND a.IP_CMP_CD=z.pb_cmp_cd
    AND z.fn_deposit_sts='')
INNER JOIN
    opm_pt_local f ON (f.pb_cmp_cd=a.ip_cmp_cd
    AND f.op_hn=a.op_hn)
INNER JOIN
    opm_pt c ON(a.op_hn=c.op_hn)
LEFT JOIN
    fnm_pay e ON(e.fn_pay_cd=a.fn_pay_cd)
LEFT JOIN
    emm_employee v ON(v.em_cmp_cd=a.ip_att_dr1_cmp_cd
    AND v.em_cd=a.ip_att_dr1 )
LEFT JOIN
    ipm_ward l ON (l.pb_cmp_cd=a.IP_CMP_CD
    AND l.ip_ward_cd=a.IP_ADM_TO_WARD)
--where a.IP_AN='2014000023' and a.IP_CMP_CD='2'
GROUP BY a.ip_cmp_cd,
    a.ip_an,
    a.op_hn,
    f.op_hn_local,
    a.op_vt_no,
    a.op_vt_date,
    a.OP_ASGN_DATE,
    a.OP_ASGN_NO,
    c.pb_pfx_des,
    c.op_name,
    c.op_sname,
    g.pb_cmp_cd,
    g.ip_an,
    a.fn_pay_cd,
    a.show_sts,
    e.fn_pay_des,
    a.ip_dischr_sts_cd,
    z.fn_deposit_no,
    v.pb_pfx_des,
    v.em_name,
    v.em_sname,
    a.ip_adm_to_rm,
    a.ip_adm_date,
    a.ip_adm_time,
    a.ip_att_dr1,
    a.IP_CMP_CD,
    l.ip_ward_des,
    a.IP_DISCHR_DATE
    
    select (CASE
            WHEN (SUM(FNT_RECEPT_DETAIL_IPD.FN_PAY) IS NULL)
            THEN 0.00
            ELSE SUM(FNT_RECEPT_DETAIL_IPD.FN_PAY)
            END)
        from FNT_RECEPT_DETAIL_IPD ON
        (FNT_RECEPT_DETAIL_IPD.PB_CMP_CD='2'
        and FNT_RECEPT_DETAIL_IPD.IP_AN='2014000023'
        AND FNT_RECEPT_DETAIL_IPD.FN_DOC_TYPE<>'006'
        
        
select * from syscat.views where viewname='V_FIN_IP_SEARCH_RPT1_1'


CREATE view v_fin_ip_search_rpt1_1
    (
        ip_cmp_cd,
        ip_an,
        op_hn,
        op_hn_local,
        ptname,
        show_sts,
        fn_pay,
        fn_disc_amt,
        fn_paid_amt,
        Arrears,
        ip_dischr_sts_cd,
        ip_adn_to_ward_des
    ) AS
SELECT
    ip_cmp_cd,
    ip_an,
    op_hn,
    op_hn_local,
    ptname,
    show_sts,
    fn_pay,
    fn_disc_amt,
    fn_paid_amt,
    (fn_pay-fn_disc_amt-fn_paid_amt) AS Arrears,
    ip_dischr_sts_cd,
    ip_adn_to_ward_des
FROM v_fin_ip_search_rpt1



select * from svt_head

select * from OPT_ASSIGN where pb_cmp_cd='1' and op_hn='2016014009' and op_vt_date='2016-02-10';

select * from OPT_VISIT where pb_cmp_cd='1' and op_hn='2016014009' and op_vt_date='2016-02-10';

                                ADMIT                 TRN
                                                 
update OPT_ASSIGN set ad_sts='ADMIT', op_asgn_fn_sts='TRN' where pb_cmp_cd='1' and op_hn='2016014009' and op_vt_date='2016-02-10';



update OPT_VISIT set op_vt_sts='ADMIT' where pb_cmp_cd='1' and op_hn='2016014009' and op_vt_date='2016-02-10';

select * from fnt_ip_keep where pb_cmp_cd='1' and ip_an='2016001285' order by fn_amt


select * from fnt_ip_keep where recno=9138655

UPDATE fnt_ip_keep set fn_amt=0 where recno=9138655


select * from xrm_code where xr_des like '%ivp%'
--  xr_cd like ''

select * from lbm_code

select * from ipt_visit where ip_cmp_cd='1' and ip_an='2016000077'

update ipt_visit set show_sts='Y' where ip_cmp_cd='1' and ip_an='2016000077';



select * from OPT_ASSIGN where pb_cmp_cd='1' and op_hn='2016000304' and op_vt_date='2016-01-04';
select * from OPT_VISIT where pb_cmp_cd='1' and op_hn='2016000304' and op_vt_date='2016-01-04';

update OPT_VISIT set op_vt_sts='' where pb_cmp_cd='1' and op_hn='2016000304' and op_vt_date='2016-01-04'

update OPT_ASSIGN set op_asgn_fn_sts='', ad_sts='' where pb_cmp_cd='1' and op_hn='2016000304' and op_vt_date='2016-01-04'

update OPT_VISIT set  where pb_cmp_cd='1' and op_hn='2016000304' and op_vt_date='2016-01-04'

select * from ipt_visit where ip_cmp_cd='1' and ip_an='2016001460'

select * from fnt_op_keep where pb_cmp_cd='1' and op_hn='2014033651' and op_vt_date='2016-02-16' --- and fn_amt=7000

select * from fnt_op_keep where pb_cmp_cd='1' and op_hn='2014033651' and op_vt_date='2016-02-16' and fn_amt=7000

update fnt_op_keep set fn_amt = 8050 where recno=32209212

select * from fnt_ip_keep where pb_cmp_cd='1' and ip_an='2016001460' and fn_amt=7000


update fnt_ip_keep set fn_amt = 8050 where recno=9158644


                                           --CTS HD    2016005819

select * from XRT_DETAIL where pb_cmp_cd='1' and xr_req_type='XRAY' and xr_req_no='2016005819';

update XRT_DETAIL set xr_pri=8050 where pb_cmp_cd='1' and xr_req_type='XRAY' and xr_req_no='2016005819';



select * from syscat.functions where funcschema='DB2ADMIN'

select op_hn from OPT_VISIT where pb_cmp_cd='1' and op_vt_date='2015-01-01'


select * from opm_pt where op_hn='2015048378'


update opm_pt set op_id_no='6014309380450' where op_hn='2015048378';



select * from ipd_claim_p1_uc where an='2016000720' and pb_cmp_cd='1' and fn_doc_type='003' and fn_doc_no='2016015641'

select pb_dep_cmp_cd, pb_dep_cd, pb_dep_des from PBM_DEPART  order by pb_dep_cd

select * from PBM_DEPART  order by pb_dep_cd

select pb_dep_cmp_cd as companyId ,pb_dep_cd as departmentId,pb_dep_des as wardId from PBM_DEPART where pb_dep_cmp_cd='1' and pb_dep_sts='F' order by pb_dep_cd


select * from syscat.views where viewname='V_FIN_BCAR'

select * from PBT_OPD_ICD10H where pb_cmp_cd='6' and op_vt_date between '2015-10-01' and '2015-10-31'

select * from PBT_OPD_ICD10D where pb_cmp_cd='6' and op_vt_date between '2015-10-01' and '2015-10-31'


select * from PBT_OPD_ICD10H where pb_cmp_cd='6' and op_vt_date between '2015-10-01' and '2015-10-31';

select * from PBT_OPD_ICD10D where pb_cmp_cd='6' and op_vt_date between '2015-10-01' and '2015-10-31';

select * from PBT_OPD_ICD10H where pb_cmp_cd='6' and op_vt_date between '2016-03-01' and '2016-03-30' order by op_vt_date, op_hn;

update PBT_OPD_ICD10D set op_vt_no=op_asgn_no where pb_cmp_cd='6' and op_vt_no=0 and op_vt_date between '2015-10-01' and '2015-10-31';
update PBT_OPD_ICD10D set op_vt_no=op_asgn_no where pb_cmp_cd='6' and op_vt_no=0 and op_vt_date between '2015-11-01' and '2015-11-30';
update PBT_OPD_ICD10D set op_vt_no=op_asgn_no where pb_cmp_cd='6' and op_vt_no=0 and op_vt_date between '2015-12-01' and '2015-12-31';
update PBT_OPD_ICD10D set op_vt_no=op_asgn_no where pb_cmp_cd='6' and op_vt_no=0 and op_vt_date between '2016-01-01' and '2016-01-31';
update PBT_OPD_ICD10D set op_vt_no=op_asgn_no where pb_cmp_cd='6' and op_vt_no=0 and op_vt_date between '2016-02-01' and '2016-02-29';
update PBT_OPD_ICD10D set op_vt_no=op_asgn_no where pb_cmp_cd='6' and op_vt_no=0 and op_vt_date between '2016-03-01' and '2016-03-31';

update PBT_OPD_ICD10D set op_vt_no=op_asgn_no where pb_cmp_cd='6' and op_vt_no=0 and op_vt_date between '2016-04-01' and '2016-04-30';

update PBT_OPD_ICD10D set op_vt_no=op_asgn_no where pb_cmp_cd='6' and op_vt_no=0 and op_vt_date between '2016-04-01' and '2016-04-30';


ALTER TABLE TESTUSER.
	DROP CONSTRAINT TEST_CONST

select * from PBT_OPD_ICD10H where pb_cmp_cd='6' and op_vt_no=0 and op_vt_date='2016-04-01';

select * from PBT_OPD_ICD10H where pb_cmp_cd='6' and op_vt_no=0 and op_vt_date='2016-05-01';

select * from PBT_OPD_ICD10D where pb_cmp_cd='6' and op_vt_date='2016-04-01';

select * from pbt_opd_icd9;

update PBT_OPD_ICD10H set op_vt_no=op_asgn_no where pb_cmp_cd='6' and op_vt_no=0 and op_vt_date='2016-03-02';
update PBT_OPD_ICD10H set op_vt_no=op_asgn_no where pb_cmp_cd='6' and op_vt_no=0 and op_vt_date='2016-03-03';
update PBT_OPD_ICD10H set op_vt_no=op_asgn_no where pb_cmp_cd='6' and op_vt_no=0 and op_vt_date='2016-03-04';
update PBT_OPD_ICD10H set op_vt_no=op_asgn_no where pb_cmp_cd='6' and op_vt_no=0 and op_vt_date='2016-03-05';
update PBT_OPD_ICD10H set op_vt_no=op_asgn_no where pb_cmp_cd='6' and op_vt_no=0 and op_vt_date='2016-03-06';
update PBT_OPD_ICD10H set op_vt_no=op_asgn_no where pb_cmp_cd='6' and op_vt_no=0 and op_vt_date='2016-03-07' and op_asgn_no<>7;
select * from PBT_OPD_ICD10H where pb_cmp_cd='6' and op_vt_no= and op_vt_date='2016-03-07';

update PBT_OPD_ICD10H set op_vt_no=op_asgn_no where pb_cmp_cd='6' and op_vt_no=0 and op_vt_date='2016-03-08';
update PBT_OPD_ICD10H set op_vt_no=op_asgn_no where pb_cmp_cd='6' and op_vt_no=0 and op_vt_date='2016-03-09';
update PBT_OPD_ICD10H set op_vt_no=op_asgn_no where pb_cmp_cd='6' and op_vt_no=0 and op_vt_date='2016-03-10';
update PBT_OPD_ICD10H set op_vt_no=op_asgn_no where pb_cmp_cd='6' and op_vt_no=0 and op_vt_date='2016-03-11';
update PBT_OPD_ICD10H set op_vt_no=op_asgn_no where pb_cmp_cd='6' and op_vt_no=0 and op_vt_date='2016-03-12';
update PBT_OPD_ICD10H set op_vt_no=op_asgn_no where pb_cmp_cd='6' and op_vt_no=0 and op_vt_date='2016-03-13';
update PBT_OPD_ICD10H set op_vt_no=op_asgn_no where pb_cmp_cd='6' and op_vt_no=0 and op_vt_date='2016-03-14';
update PBT_OPD_ICD10H set op_vt_no=op_asgn_no where pb_cmp_cd='6' and op_vt_no=0 and op_vt_date='2016-03-15';
update PBT_OPD_ICD10H set op_vt_no=op_asgn_no where pb_cmp_cd='6' and op_vt_no=0 and op_vt_date='2016-03-16';
update PBT_OPD_ICD10H set op_vt_no=op_asgn_no where pb_cmp_cd='6' and op_vt_no=0 and op_vt_date='2016-03-17';
select * from PBT_OPD_ICD10H where pb_cmp_cd='6'  and op_vt_date='2016-03-17';
update PBT_OPD_ICD10H set op_vt_no=op_asgn_no where pb_cmp_cd='6' and op_vt_no=0 and op_vt_date='2016-03-18';
select * from PBT_OPD_ICD10H where pb_cmp_cd='6'  and op_vt_date='2016-03-18';

update PBT_OPD_ICD10H set op_vt_no=op_asgn_no where pb_cmp_cd='6' and op_vt_no=0 and op_vt_date='2016-03-19';
update PBT_OPD_ICD10H set op_vt_no=op_asgn_no where pb_cmp_cd='6' and op_vt_no=0 and op_vt_date='2016-03-20';
update PBT_OPD_ICD10H set op_vt_no=op_asgn_no where pb_cmp_cd='6' and op_vt_no=0 and op_vt_date='2016-03-21';
update PBT_OPD_ICD10H set op_vt_no=op_asgn_no where pb_cmp_cd='6' and op_vt_no=0 and op_vt_date='2016-03-22';
update PBT_OPD_ICD10H set op_vt_no=op_asgn_no where pb_cmp_cd='6' and op_vt_no=0 and op_vt_date='2016-03-23';
update PBT_OPD_ICD10H set op_vt_no=op_asgn_no where pb_cmp_cd='6' and op_vt_no=0 and op_vt_date='2016-03-24';
update PBT_OPD_ICD10H set op_vt_no=op_asgn_no where pb_cmp_cd='6' and op_vt_no=0 and op_vt_date='2016-03-25';
update PBT_OPD_ICD10H set op_vt_no=op_asgn_no where pb_cmp_cd='6' and op_vt_no=0 and op_vt_date='2016-03-26';
update PBT_OPD_ICD10H set op_vt_no=op_asgn_no where pb_cmp_cd='6' and op_vt_no=0 and op_vt_date='2016-03-27';
update PBT_OPD_ICD10H set op_vt_no=op_asgn_no where pb_cmp_cd='6' and op_vt_no=0 and op_vt_date='2016-03-28';
update PBT_OPD_ICD10H set op_vt_no=op_asgn_no where pb_cmp_cd='6' and op_vt_no=0 and op_vt_date='2016-03-29';
update PBT_OPD_ICD10H set op_vt_no=op_asgn_no where pb_cmp_cd='6' and op_vt_no=0 and op_vt_date='2016-03-30';
update PBT_OPD_ICD10H set op_vt_no=op_asgn_no where pb_cmp_cd='6' and op_vt_no=0 and op_vt_date='2016-03-31';




update PBT_opd_icd9 set op_vt_no=op_asgn_no where pb_cmp_cd='6' and op_vt_no=0 and op_vt_date between  '2016-03-01' and '2016-03-31';

select * from syscat. REFPBT_OPD_ICD1177


select * from PBT_OPD_ICD10H where pb_cmp_cd='6' and op_vt_date between '2016-11-10' and '2016-11-10' and op_hn='2016120050';

select * from PBT_OPD_ICD10D where pb_cmp_cd='6' and op_vt_date between '2016-11-10' and '2016-11-10' and op_hn='2016120050';

update PBT_OPD_ICD10D set op_vt_no=op_asgn_no where pb_cmp_cd='6' and op_vt_date between '2016-11-10' and '2016-11-10' and op_hn='2016120050';


update PBT_OPD_ICD10D set op_vt_no=op_asgn_no where pb_cmp_cd='6' and op_vt_date between '2016-11-17' and '2016-11-17' and op_hn='2008204842';




update PBT_OPD_ICD10H set op_vt_no=op_asgn_no where pb_cmp_cd='6' and op_vt_date between '2016-11-10' and '2016-11-10'


update PBT_OPD_ICD10H set op_vt_no=op_asgn_no where pb_cmp_cd='6' and op_vt_no=0 and op_vt_date between '2016-03-08' and '2016-03-30';

update PBT_OPD_ICD10H set op_vt_no=op_asgn_no where pb_cmp_cd='6' and op_vt_no=0 and op_vt_date between '2015-10-01' and '2015-10-31';
update PBT_OPD_ICD10H set op_vt_no=op_asgn_no where pb_cmp_cd='6' and op_vt_no=0 and op_vt_date between '2015-11-01' and '2015-11-30';
update PBT_OPD_ICD10H set op_vt_no=op_asgn_no where pb_cmp_cd='6' and op_vt_no=0 and op_vt_date between '2015-12-01' and '2015-12-31';
update PBT_OPD_ICD10H set op_vt_no=op_asgn_no where pb_cmp_cd='6' and op_vt_no=0 and op_vt_date between '2016-01-01' and '2016-01-31';
update PBT_OPD_ICD10H set op_vt_no=op_asgn_no where pb_cmp_cd='6' and op_vt_no=0 and op_vt_date between '2016-02-01' and '2016-02-29';
update PBT_OPD_ICD10H set op_vt_no=op_asgn_no where pb_cmp_cd='6' and op_vt_no=0 and op_vt_date between '2016-03-01' and '2016-03-31';

update PBT_OPD_ICD10H set op_vt_no=op_asgn_no where pb_cmp_cd='6' and op_vt_no=0 and op_vt_date between '2016-07-01' and '2016-07-31';
update PBT_OPD_ICD10H set op_vt_no=op_asgn_no where pb_cmp_cd='6' and op_vt_no=0 and op_vt_date between '2016-08-01' and '2016-08-30';
update PBT_OPD_ICD10H set op_vt_no=op_asgn_no where pb_cmp_cd='6' and op_vt_no=0 and op_vt_date between '2016-09-01' and '2016-09-30';
update PBT_OPD_ICD10H set op_vt_no=op_asgn_no where pb_cmp_cd='6' and op_vt_no=0 and op_vt_date between '2016-10-01' and '2016-10-31';
update PBT_OPD_ICD10H set op_vt_no=op_asgn_no where pb_cmp_cd='6' and op_vt_no=0 and op_vt_date between '2016-11-01' and '2016-11-30';

update PBT_OPD_ICD10H set op_vt_no=op_asgn_no where pb_cmp_cd='6' and op_vt_no=0 and op_vt_date between '2016-04-01' and '2016-04-30';

select * from PBT_OPD_ICD10D where pb_cmp_cd='6' and op_vt_date between '2016-03-01' and '2016-03-31';

update PBT_OPD_ICD10D set op_vt_no=op_asgn_no where pb_cmp_cd='6' and op_vt_no=0 and op_vt_date between '2016-03-01' and '2016-03-31';

update PBT_OPD_ICD10H set op_vt_no=op_asgn_no where pb_cmp_cd='6' and op_vt_no=0 and op_vt_date between '2016-03-01' and '2016-03-31';

update PBT_OPD_ICD10H set op_vt_no=op_asgn_no where pb_cmp_cd='6' and op_vt_no=0 and op_vt_date between '2016-04-01' and '2016-04-30';

update PBT_OPD_ICD10H set op_vt_no=op_asgn_no where pb_cmp_cd='6' and op_vt_no=0 and op_vt_date between '2016-10-01' and '2016-04-30';

update PBT_OPD_ICD10D set op_vt_no=op_asgn_no where pb_cmp_cd='6' and op_vt_no=0 and op_vt_date ='2015-11-27'

update PBT_OPD_ICD10H set op_vt_no=op_asgn_no where pb_cmp_cd='6' and op_vt_no=0 and op_vt_date ='2015-10-08'

update PBT_OPD_ICD10H set op_vt_no=op_asgn_no where pb_cmp_cd='6' and op_vt_no=0 and op_vt_date ='2015-10-08'

select * from PBT_OPD_ICD10D where pb_cmp_cd='6' and op_vt_date = '2015-10-01' -- and '2016-02-29';

select * from PBT_OPD_ICD10D where pb_cmp_cd='6' and op_vt_date between '2015-10-01' and '2015-10-31';

select count(*) from PBT_OPD_ICD10H where pb_cmp_cd='6' and op_vt_date between '2015-10-01' and '2015-10-31' and op_vt_no=0;

select count(*) from PBT_OPD_ICD10H where pb_cmp_cd='6' and op_vt_date between '2015-11-01' and '2015-11-30' and op_vt_no=0;

select * from PBT_OPD_ICD10H where pb_cmp_cd='6' and op_vt_date between '2016-11-01' and '2016-11-30' and op_vt_no=0;

--delete from  PBT_OPD_ICD10H where pb_cmp_cd='6' and op_vt_date between '2015-10-01' and '2015-10-31' and op_vt_no=0;

select count(*) from PBT_OPD_ICD10H where pb_cmp_cd='6' and op_vt_date between '2015-10-01' and '2015-10-31' and op_vt_no>0;
select count(*) from PBT_OPD_ICD10H where pb_cmp_cd='6' and op_vt_date between '2015-10-01' and '2015-10-31' and op_vt_no>0;
select count(*) from PBT_OPD_ICD10H where pb_cmp_cd='6' and op_vt_date between '2015-10-01' and '2015-10-31' and op_vt_no>0;



select * from PBT_OPD_ICD10H where pb_cmp_cd='6' and op_vt_date between '2016-10-01' and '2016-10-31' and op_hn='2016107931';-- and op_vt_no=0;
select * from PBT_OPD_ICD10D where pb_cmp_cd='6' and op_vt_date between '2016-10-01' and '2016-10-31' and op_hn='2016107931';-- and op_vt_no=0;

update PBT_OPD_ICD10D set op_vt_no=op_asgn_no where pb_cmp_cd='6' and op_vt_date between '2016-10-01' and '2016-10-31' and op_hn='2016107931';
update PBT_OPD_ICD10D set op_vt_no=op_asgn_no where pb_cmp_cd='6' and op_vt_date between '2016-10-01' and '2016-10-31' and op_hn='2009000844';
update PBT_OPD_ICD10D set op_vt_no=op_asgn_no where pb_cmp_cd='6' and op_vt_date between '2016-10-01' and '2016-10-31' and op_hn='2008203312';
update PBT_OPD_ICD10D set op_vt_no=op_asgn_no where pb_cmp_cd='6' and op_vt_date between '2016-10-01' and '2016-10-31' and op_hn='2014030987';  ---
update PBT_OPD_ICD10D set op_vt_no=op_asgn_no where pb_cmp_cd='6' and op_vt_date between '2016-10-01' and '2016-10-31' and op_hn='2008209772';
update PBT_OPD_ICD10D set op_vt_no=op_asgn_no where pb_cmp_cd='6' and op_vt_date between '2016-10-01' and '2016-10-31' and op_hn='2008211268';
update PBT_OPD_ICD10D set op_vt_no=op_asgn_no where pb_cmp_cd='6' and op_vt_date between '2016-10-01' and '2016-10-31' and op_hn='2008207879';
update PBT_OPD_ICD10D set op_vt_no=op_asgn_no where pb_cmp_cd='6' and op_vt_date between '2016-10-01' and '2016-10-31' and op_hn='2012015739';
update PBT_OPD_ICD10D set op_vt_no=op_asgn_no where pb_cmp_cd='6' and op_vt_date between '2016-10-01' and '2016-10-31' and op_hn='2008211633';
update PBT_OPD_ICD10D set op_vt_no=op_asgn_no where pb_cmp_cd='6' and op_vt_date between '2016-10-01' and '2016-10-31' and op_hn='2008210082';
update PBT_OPD_ICD10D set op_vt_no=op_asgn_no where pb_cmp_cd='6' and op_vt_date between '2016-10-01' and '2016-10-31' and op_hn='2016041458';
update PBT_OPD_ICD10D set op_vt_no=op_asgn_no where pb_cmp_cd='6' and op_vt_date between '2016-10-01' and '2016-10-31' and op_hn='2009000844';
update PBT_OPD_ICD10D set op_vt_no=op_asgn_no where pb_cmp_cd='6' and op_vt_date between '2016-10-01' and '2016-10-31' and op_hn='2009000844';
update PBT_OPD_ICD10D set op_vt_no=op_asgn_no where pb_cmp_cd='6' and op_vt_date between '2016-10-01' and '2016-10-31' and op_hn='2009000844';
update PBT_OPD_ICD10D set op_vt_no=op_asgn_no where pb_cmp_cd='6' and op_vt_date between '2016-10-01' and '2016-10-31' and op_hn='2009000844';
update PBT_OPD_ICD10D set op_vt_no=op_asgn_no where pb_cmp_cd='6' and op_vt_date between '2016-10-01' and '2016-10-31' and op_hn='2009000844';


select * from PBT_OPD_ICD10D where pb_cmp_cd='6' and op_vt_date between '2016-10-01' and '2016-10-31' --and op_vt_no=0;

select * from pbt_opd_icd9 where pb_cmp_cd='6' and op_vt_date between '2016-10-01' and '2016-10-31' --and op_vt_no=0;

select count(*) from PBT_OPD_ICD10H where pb_cmp_cd='6' and op_vt_date between '2015-11-01' and '2015-11-30' and op_vt_no=0;

select * from pbm_cmp


select * from PBT_OPD_ICD10H where pb_cmp_cd='6' and op_vt_date between '2016-03-01' and '2016-03-31' and op_vt_no=0;

select * from PBT_OPD_ICD10D where pb_cmp_cd='6' and op_vt_date between '2016-03-01' and '2016-03-31' and op_vt_no=0;

select * from pbt_opd_icd9 where pb_cmp_cd='6' and op_vt_date between '2016-04-01' and '2016-04-01' and op_vt_no>0;

update PBT_OPD_ICD10H set op_vt_no=op_asgn_no where pb_cmp_cd='6' and op_vt_no=0 and op_vt_date between '2016-04-01' and '2016-04-01';

update PBT_OPD_ICD10H set op_vt_no=op_asgn_no where pb_cmp_cd='6' and op_vt_no=0 and op_vt_date between '2016-11-01' and '2016-11-30';

update PBT_OPD_ICD10H set op_vt_no=op_asgn_no where pb_cmp_cd='6' and op_vt_no=0 and op_vt_date between '2016-12-01' and '2016-12-31';

update PBT_OPD_ICD10H set op_vt_no=op_asgn_no where pb_cmp_cd='6' and op_vt_no=0 and op_vt_date='2016-04-02';
update PBT_OPD_ICD10H set op_vt_no=op_asgn_no where pb_cmp_cd='6' and op_vt_no=0 and op_vt_date='2016-04-03';
update PBT_OPD_ICD10H set op_vt_no=op_asgn_no where pb_cmp_cd='6' and op_vt_no=0 and op_vt_date='2016-04-04';
update PBT_OPD_ICD10H set op_vt_no=op_asgn_no where pb_cmp_cd='6' and op_vt_no=0 and op_vt_date='2016-04-05';
update PBT_OPD_ICD10H set op_vt_no=op_asgn_no where pb_cmp_cd='6' and op_vt_no=0 and op_vt_date='2016-04-06';
update PBT_OPD_ICD10H set op_vt_no=op_asgn_no where pb_cmp_cd='6' and op_vt_no=0 and op_vt_date='2016-04-07';
update PBT_OPD_ICD10H set op_vt_no=op_asgn_no where pb_cmp_cd='6' and op_vt_no=0 and op_vt_date='2016-04-08';
update PBT_OPD_ICD10H set op_vt_no=op_asgn_no where pb_cmp_cd='6' and op_vt_no=0 and op_vt_date='2016-04-09';
update PBT_OPD_ICD10H set op_vt_no=op_asgn_no where pb_cmp_cd='6' and op_vt_no=0 and op_vt_date='2016-04-10';
update PBT_OPD_ICD10H set op_vt_no=op_asgn_no where pb_cmp_cd='6' and op_vt_no=0 and op_vt_date between '2016-04-10' and '2016-04-30';

select * from PBM_CMP where pb_cmp_cd='6'

select * from PBT_OPD_ICD10H where pb_cmp_cd='6' and op_vt_date between '2016-10-01' and '2016-11-30';

select * from PBT_OPD_ICD10D where pb_cmp_cd='6' and op_vt_date between '2016-10-01' and '2016-11-30';

select * from PBT_OPD_ICD10H where pb_cmp_cd='6' and op_vt_no=0 and op_vt_date between '2016-06-01' and '2016-06-30';

update PBT_OPD_ICD10H set op_vt_no=op_asgn_no where pb_cmp_cd='6' and op_vt_no=0 and op_vt_date between '2016-06-01' and '2016-06-30';

select * from PBT_OPD_ICD10H where pb_cmp_cd='6' and op_vt_no=0 and op_vt_date between '2016-07-01' and '2016-07-30';

select * from PBT_OPD_ICD10H where pb_cmp_cd='6' and op_vt_no=0 and op_vt_date between '2016-07-01' and '2016-07-30';


select * from PBT_OPD_ICD10H where pb_cmp_cd='6' and op_vt_date between '2016-11-02' and '2016-11-02' and op_vt_no=0;

select * from PBT_OPD_ICD10H where pb_cmp_cd='6' and op_vt_date between '2016-11-03' and '2016-11-03' and not op_asgn_no in (7, 10);

select * from PBT_OPD_ICD10H where pb_cmp_cd='6' and op_vt_date between '2016-11-04' and '2016-11-04'


select * from PBT_OPD_ICD10H where pb_cmp_cd='6' and op_vt_date between '2016-11-16' and '2016-11-16'

select * from PBT_OPD_ICD10H where pb_cmp_cd='6' and op_vt_date between '2016-11-03' and '2016-11-03';

select * from PBT_OPD_ICD10D where pb_cmp_cd='6' and op_vt_date between '2016-11-02' and '2016-11-02';

select * from PBT_OPD_ICD10D where pb_cmp_cd='6' and op_vt_date between '2016-11-01' and '2016-11-30' and op_asgn_no in (17, 28, 7, 10, 4);

select * from PBT_OPD_ICD9 where pb_cmp_cd='6' and op_vt_date between '2016-11-01' and '2016-11-30';


update PBT_OPD_ICD10D set op_vt_no=op_asgn_no where pb_cmp_cd='6' and op_vt_date between '2016-11-01' and '2016-11-30' and not op_asgn_no in (17, 28, 7, 10, 4);

update PBT_OPD_ICD10H set op_vt_no=op_asgn_no where pb_cmp_cd='6' and op_vt_date between '2016-11-03' and '2016-11-03' and not op_asgn_no in (7, 10);

update PBT_OPD_ICD10H set op_vt_no=op_asgn_no where pb_cmp_cd='6' and op_vt_date between '2016-11-16' and '2016-11-16' and not op_asgn_no in (4);

update PBT_OPD_ICD10H set op_vt_no=op_asgn_no where pb_cmp_cd='6' and op_vt_date between '2016-11-04' and '2016-11-04' and op_vt_no=0;

update PBT_OPD_ICD10H set op_vt_no=op_asgn_no where pb_cmp_cd='6' and op_vt_date between '2016-11-06' and '2016-11-06' and op_vt_no=0;

update PBT_OPD_ICD10H set op_vt_no=op_asgn_no where pb_cmp_cd='6' and op_vt_date between '2016-11-07' and '2016-11-07' and op_vt_no=0;

update PBT_OPD_ICD10H set op_vt_no=op_asgn_no where pb_cmp_cd='6' and op_vt_date between '2016-11-08' and '2016-11-15' and op_vt_no=0;

update PBT_OPD_ICD10H set op_vt_no=op_asgn_no where pb_cmp_cd='6' and op_vt_date between '2016-11-17' and '2016-11-20' and op_vt_no=0;

update PBT_OPD_ICD10H set op_vt_no=op_asgn_no where pb_cmp_cd='6' and op_vt_date between '2016-11-21' and '2016-11-30' and op_vt_no=0;

update PBT_OPD_ICD10H set op_vt_no=-1 where pb_cmp_cd='6' and op_vt_no=0 and op_vt_date between '2016-11-02' and '2016-11-02' and op_asgn_no=17;

update PBT_OPD_ICD10H set op_vt_no=op_asgn_no where pb_cmp_cd='6' and op_vt_no=0 and op_vt_date between '2016-11-02' and '2016-11-02' and op_asgn_no=28;

update PBT_OPD_ICD10H set op_vt_no=op_asgn_no where pb_cmp_cd='6' and op_vt_no=0 and op_vt_date between '2016-11-02' and '2016-11-02' and op_asgn_no=28;

update PBT_OPD_ICD10H set op_vt_no=op_asgn_no where pb_cmp_cd='6' and op_vt_no=0 and op_vt_date between '2016-11-03' and '2016-11-03';

update PBT_OPD_ICD10H set op_vt_no=op_asgn_no where pb_cmp_cd='6' and op_vt_no=0 and op_vt_date between '2016-11-01' and '2016-11-01';

update PBT_OPD_ICD10H set op_vt_no=op_asgn_no where pb_cmp_cd='6' and op_vt_no=0 and op_vt_date between '2016-11-02' and '2016-11-02';

update PBT_OPD_ICD10H set op_vt_no=op_asgn_no where pb_cmp_cd='6' and op_vt_no=0 and op_vt_date between '2016-06-01' and '2016-06-30';

update PBT_OPD_ICD10H set op_vt_no=op_asgn_no where pb_cmp_cd='6' and op_vt_no=0 and op_vt_date between '2016-11-01' and '2016-06-30';

update PBT_OPD_ICD10H set op_vt_no=op_asgn_no where pb_cmp_cd='6' and op_vt_no=0 and op_vt_date between '2016-11-01' and '2016-11-30';

update PBT_OPD_ICD10D set op_vt_no=op_asgn_no where pb_cmp_cd='6' and op_vt_no=0 and op_vt_date between '2016-07-01' and '2016-07-30';


update PBT_OPD_ICD10D set op_vt_no=op_asgn_no where pb_cmp_cd='6' and op_vt_no=0 and op_vt_date between '2016-10-01' and '2016-10-31';

update PBT_OPD_ICD10D set op_vt_no=op_asgn_no where pb_cmp_cd='6' and op_vt_no=0 and op_vt_date between '2016-11-01' and '2016-11-30';

update PBT_OPD_ICD10H set op_vt_no=op_asgn_no where pb_cmp_cd='6' and op_vt_no=0 and op_vt_date between '2016-08-01' and '2016-08-30';

update PBT_OPD_ICD10D set op_vt_no=op_asgn_no where pb_cmp_cd='6' and op_vt_no=0 and op_vt_date between '2016-08-01' and '2016-08-30';


update PBT_OPD_ICD10H set op_vt_no=op_asgn_no where pb_cmp_cd='6' and op_vt_no=0 and op_vt_date between '2016-12-14' and '2016-12-14';

select * from PBT_OPD_ICD10H where pb_cmp_cd='6' and op_vt_date between '2017-02-01' and '2017-02-28';

select * from PBT_OPD_ICD10H where pb_cmp_cd='6' and op_vt_date between '2016-12-02' and '2016-12-31';



select * from PBT_OPD_ICD10D where pb_cmp_cd='6' and op_vt_date between '2017-02-01' and '2017-02-28';-- and op_vt_no=0;

select * from PBM_CMP where pb_cmp_cd='6'


update PBT_OPD_ICD10H set op_vt_no=op_asgn_no where pb_cmp_cd='6' and op_vt_no=0 and op_vt_date between '2016-06-01' and '2016-06-30';

select * from syscat.views where viewname='V_OPCHRONIC_SHOW'

drop view v_OPChronic_show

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
inner join OPT_ASSIGN e on(a.PB_CMP_CD=e.PB_CMP_CD and a.OP_VT_DATE=e.OP_VT_DATE and a.OP_VT_NO=e.OP_VT_NO and a.OP_VT_DATE=e.OP_VT_DATE)
inner join fnm_pay f on (f.FN_PAY_CD=e.FN_PAY_CD)
WHERE --a.pb_cmp_cd='1'
    --and a.op_vt_date between '2012-09-01' and '2012-09-30'
    --and      \
    f.FN_PAY_CD2='S' and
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
        like 'F21%' OR
        (
            a.icd10_diag_cd
        )
        like 'F22%' OR
        (
            a.icd10_diag_cd
        )
        like 'F23%' OR
        (
            a.icd10_diag_cd
        )
        like 'F24%' OR
        (
            a.icd10_diag_cd
        )
        like 'F25%' OR
        (
            a.icd10_diag_cd
        )
        like 'F26%' OR
        (
            a.icd10_diag_cd
        )
        like 'F27%' OR
        (
            a.icd10_diag_cd
        )
        like 'F28%' OR
        (
            a.icd10_diag_cd
        )
        like 'F29%'
    )
    AND b.op_id_no<>''


update PBT_OPD_ICD10H set op_vt_no=op_asgn_no where pb_cmp_cd='6' and op_vt_no=0 and op_vt_date between '2016-05-01' and '2016-05-31';

select * from PBT_OPD_ICD10D where pb_cmp_cd='6' and op_vt_date between '2016-04-01' and '2016-05-31' and op_vt_no=0;

select * from PBT_OPD_ICD10D where pb_cmp_cd='6' and op_vt_date between '2016-04-01' and '2016-05-31' and op_vt_no=0;

select * from PBT_OPD_ICD10D where pb_cmp_cd='6' and op_vt_no=0 and op_vt_date between '2016-08-01' and '2016-08-31';

select * from PBT_OPD_ICD10D where pb_cmp_cd='6' and op_vt_date between '2016-06-01' and '2016-06-30' and op_vt_no=0;

update PBT_OPD_ICD10D set op_vt_no=op_asgn_no where pb_cmp_cd='6' and op_vt_no=0 and op_vt_date between '2016-04-01' and '2016-05-31';

update PBT_OPD_ICD10D set op_vt_no=op_asgn_no where pb_cmp_cd='6' and op_vt_no=0 and op_vt_date between '2016-06-01' and '2016-06-30';

update PBT_OPD_ICD10D set op_vt_no=op_asgn_no where pb_cmp_cd='6' and op_vt_no=0 and op_vt_date between '2016-07-01' and '2016-07-30';

update PBT_OPD_ICD10D set op_vt_no=op_asgn_no where pb_cmp_cd='6' and op_vt_no=0 and op_vt_date between '2016-06-01' and '2016-06-30';




update PBT_OPD_ICD10D set op_vt_no=op_asgn_no where pb_cmp_cd='6' and op_vt_no=0 and op_vt_date between '2016-08-01' and '2016-08-31';

update PBT_OPD_ICD10D set op_vt_no=op_asgn_no where pb_cmp_cd='6' and op_vt_no=0 and op_vt_date between '2016-09-01' and '2016-09-30';

update PBT_OPD_ICD10D set op_vt_no=op_asgn_no where pb_cmp_cd='6' and op_vt_no=0 and op_vt_date between '2016-10-01' and '2016-10-31';

update PBT_OPD_ICD10D set op_vt_no=op_asgn_no where pb_cmp_cd='6' and op_vt_no=0 and op_vt_date between '2016-11-01' and '2016-11-30';

select * from pbt_opd_icd9 where pb_cmp_cd='6' and op_vt_no=0 and op_vt_date between '2016-04-01' and '2016-06-30';

update pbt_opd_icd9 set op_vt_no=op_asgn_no where pb_cmp_cd='6' and op_vt_no=0 and op_vt_date between '2016-04-01' and '2016-06-30';

update pbt_opd_icd9 set op_vt_no=op_asgn_no where pb_cmp_cd='6' and op_vt_no=0 and op_vt_date between '2016-08-01' and '2016-08-31';

update pbt_opd_icd9 set op_vt_no=op_asgn_no where pb_cmp_cd='6' and op_vt_no=0 and op_vt_date between '2016-09-01' and '2016-09-30';

update pbt_opd_icd9 set op_vt_no=op_asgn_no where pb_cmp_cd='6' and op_vt_no=0 and op_vt_date between '2016-10-01' and '2016-10-31';

update pbt_opd_icd9 set op_vt_no=op_asgn_no where pb_cmp_cd='6' and op_vt_no=0 and op_vt_date between '2016-11-01' and '2016-11-30';

update pbt_opd_icd9 set op_vt_no=op_asgn_no where pb_cmp_cd='6' and op_vt_no=0 and op_vt_date between '2016-11-01' and '2016-11-30';

select * from PBM_CMP where pb_cmp_cd='6';

select * from PBT_OPD_ICD10D where pb_cmp_cd='6' and op_vt_date between '2015-11-01' and '2015-11-30' and op_vt_no=0;

delete from  PBT_OPD_ICD10D where pb_cmp_cd='6' and op_vt_date between '2015-11-01' and '2015-11-30' and op_vt_no=0;

--delete from  PBT_OPD_ICD10H where pb_cmp_cd='6' and op_vt_date between '2015-10-01' and '2015-10-31' and op_vt_no=0;

select count(*) from PBT_OPD_ICD10H where pb_cmp_cd='6' and op_vt_date between '2015-12-01' and '2015-12-31' and op_vt_no=0;
select count(*) from PBT_OPD_ICD10H where pb_cmp_cd='6' and op_vt_date between '2016-01-01' and '2016-01-31' and op_vt_no=0;
select count(*) from PBT_OPD_ICD10H where pb_cmp_cd='6' and op_vt_date between '2016-02-01' and '2016-02-29' and op_vt_no=0;
select count(*) from PBT_OPD_ICD10H where pb_cmp_cd='6' and op_vt_date between '2016-03-01' and '2016-03-31' and op_vt_no=0;

select count(*) from PBT_OPD_ICD10H where pb_cmp_cd='6' and op_vt_date between '2016-03-01' and '2016-03-31' and op_vt_no=0;


select * from  PBT_OPD_ICD10H where pb_cmp_cd='6' and op_vt_no=0 and op_vt_date between '2016-10-01' and '2016-10-31';

select * from  PBT_OPD_ICD10H where pb_cmp_cd='6' and op_vt_no=0 and op_vt_date between '2016-10-01' and '2016-10-31' and op_asgn_no=4;

update PBT_OPD_ICD10H set op_vt_no=op_asgn_no where pb_cmp_cd='6' and op_vt_no=0 and op_vt_date between '2016-10-01' and '2016-10-31' and op_asgn_no=1;

update PBT_OPD_ICD10H set op_vt_no=op_asgn_no where pb_cmp_cd='6' and op_vt_no=0 and op_vt_date between '2016-10-01' and '2016-10-31' and op_asgn_no=4;

update PBT_OPD_ICD10H set op_vt_no=op_asgn_no where pb_cmp_cd='6' and op_vt_no=0 and op_vt_date between '2016-10-01' and '2016-10-31' and op_asgn_no=8;

update PBT_OPD_ICD10H set op_vt_no=op_asgn_no where pb_cmp_cd='6' and op_vt_no=0 and op_vt_date between '2016-10-01' and '2016-10-31' and op_asgn_no=12;

update PBT_OPD_ICD10H set op_vt_no=op_asgn_no where pb_cmp_cd='6' and op_vt_no=0 and op_vt_date between '2016-10-01' and '2016-10-31' and op_asgn_no=14;

update PBT_OPD_ICD10H set op_vt_no=op_asgn_no where pb_cmp_cd='6' and op_vt_no=0 and op_vt_date between '2016-10-01' and '2016-10-31' and op_asgn_no=7;

update PBT_OPD_ICD10H set op_vt_no=op_asgn_no where pb_cmp_cd='6' and op_vt_no=0 and op_vt_date between '2016-10-01' and '2016-10-31' and op_asgn_no=13;

update PBT_OPD_ICD10H set op_vt_no=op_asgn_no where pb_cmp_cd='6' and op_vt_no=0 and op_vt_date between '2016-10-01' and '2016-10-31' and op_asgn_no=4;

update PBT_OPD_ICD10H set op_vt_no=op_asgn_no where pb_cmp_cd='6' and op_vt_no=0 and op_vt_date between '2016-10-01' and '2016-10-31' and op_asgn_no=5;


select * from  PBT_OPD_ICD10H where pb_cmp_cd='6' and op_vt_no>0 and op_vt_date between '2016-10-01' and '2016-10-31';

update PBT_OPD_ICD10H set op_vt_no=op_asgn_no where pb_cmp_cd='6' and op_vt_no=0 and op_vt_date between '2016-10-01' and '2016-10-31';

ALTER TABLE PBT_OPD_ICD10D ALTER FOREIGN KEY REFPBT_OPD_ICD1176 NOT ENFORCED

ALTER TABLE PBT_OPD_ICD10D ALTER FOREIGN KEY REFPBT_OPD_ICD1176 ENFORCED

select * from syscat.views where viewname='SEARCH_OLD_HN_MTC5_1'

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
    f_cardsts(pt_local.pb_cmp_cd, pt_local.op_hn) AS SCAN_STS,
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
    
    
select * from syscat.functions where funcname='F_CARDSTS'


create function f_cardsts(apb_cmp_cd varchar(20), aop_hn varchar(20))
returns varchar(1)
BEGIN ATOMIC
      declare A, B Date;
      declare result varchar(1);
      set a = (select Max(op_vt_date) from OPT_ASSIGN where pb_cmp_cd=apb_cmp_cd and op_hn=aop_hn group by op_hn);
      set b = (select Max(op_vt_date) from opt_document_media where pb_cmp_cd=apb_cmp_cd and op_hn=aop_hn group by op_hn);

      set result = 'F';
      if a=b then
        set result = 'T';
      end if;

      if result='F' then
        if b=current date then
          set result = 'T';
        end if;
      end if;
      if b is null then
        set result = 'F';
      end if;
      return result;
end

drop function f_card_count;

create function f_card_count(apb_cmp_cd varchar(20), aop_hn varchar(20))
returns int
BEGIN ATOMIC
  declare a int;
  set a = (select count(*) as counts from opt_document_media where pb_cmp_cd=apb_cmp_cd and op_hn=aop_hn );
  if (a is null) then
    set a = 0;
  end if;
  return a;
end


create function f_card_count(apb_cmp_cd varchar(20), aop_hn varchar(20))
returns int
BEGIN ATOMIC
  declare a int;
  set a = (select pb_cm as counts from opt_document_media where pb_cmp_cd=apb_cmp_cd and op_hn=aop_hn group by op_hn);
  if (a is null) then
    set a = 0;
  end if;
  return a;
end


create index pk_document_media on  opt_document_media(pb_cmp_cd, op_hn);

select f_card_count('1', op_hn) as CHANA from opm_pt FETCH FIRST 1000 ROW ONLY


--create function f_

select * from ipt_visit where ip_cmp_cd='1' and ip_an='2016002323'

update ipt_visit set show_sts='Y' where ip_cmp_cd='1' and ip_an='2016002323'


select * from OPT_ASSIGN where pb_cmp_cd='1' and op_hn='2012108433' and op_vt_date='2016-03-11' and op_asgn_no=1037

update OPT_ASSIGN  set op_asgn_fn_sts='', ad_sts='' where  pb_cmp_cd='1' and op_hn='2012108433' and op_vt_date='2016-03-11' and op_asgn_no=1037


select * from syscat.views where viewname='SEARCH_OLD_HN_MTC5_1'

select * from pbm_cmp


select * from PBT_OPD_ICD10H where pb_cmp_cd='6' and op_vt_date between '2015-10-01' and '2016-01-01'


select * from PBT_OPD_ICD10H where pb_cmp_cd='6' and op_vt_date between '2015-12-25' and '2015-12-25' and op_hn='2008198658'


select * from PBT_OPD_ICD10H where op_vt_date between '2015-12-25' and '2015-12-25' and op_hn='2008198658'


select * from opt_assign a
left join opt_visit b on(a.PB_CMP_CD=b.pb_cmp_cd and a.op_hn=b.op_hn and a.OP_VT_DATE=b.OP_VT_DATE)


select * from opm_type;

update opm_type set description=description||'('||description1||')' where id in (13, 14, 15)

update opm_type set description1='บันทึกการผ่าตัด' where id in 22

select * from pbm_cmp


select * from fnt_recept_head where pb_cmp_cd='16' and ip_an='2015000009'

update fnt_recept_head set ar_cd='20150000009' where pb_cmp_cd='16' and ip_an='2015000009' and idx_hno=4615741;

select * from ipt_visit where ip_cmp_cd='1' and ip_an='2016002324'

select * from IPM_DISCHARGE_STATUS

select * from IPM_DISCHARGE_TYPE

select * from IPT_VISIT where ip_cmp_cd='1' and ip_an='2016002324';

update IPT_VISIT set ip_dischr_type_cd='A', ip_dischr_sts_cd='B' where ip_cmp_cd='1' and ip_an='2016002324'

select * from OPM_PT_LOCAL where pb_cmp_cd='1' and op_hn_local='2014001183';

select * from opm_type

select * from OPM_PT_LOCAL where pb_cmp_cd='1' and op_hn_local='2011008657';

select * from OPT_DOCUMENT_MEDIA where op_hn='2011017188' and pb_cmp_cd='1' --and type_id=19;

delete from OPT_DOCUMENT_MEDIA where op_hn='2011017188' and pb_cmp_cd='1'

select * from OPT_DOCUMENT_MEDIA where op_hn='2014002534' and pb_cmp_cd='1' and type_id=19;

delete from OPT_DOCUMENT_MEDIA where op_hn='2014002534' and pb_cmp_cd='1' and type_id=19;


select * from EMM_EMPLOYEE where em_name='ชนะ';

select * from opm_pt

select count(c.op_hn_local) as count, c.op_hn_local, b.op_sex, (b.pb_pfx_des||' '||b.op_name||'  '||b.op_sname) as name,
timestampdiff(256, char(current timestamp-b.op_birth)) as years from PBT_OPD_ICD10D a
left join opm_pt b on (b.op_hn=a.op_hn)
left join opm_pt_local c on (c.op_hn=a.op_hn and c.pb_cmp_cd='1')
where a.pb_cmp_cd='1' and a.icd10_diag_cd='E119'
group by c.op_hn_local, b.op_sex, b.pb_pfx_des, b.op_name, b.op_sname, b.op_birth order by count(a.op_hn) desc

select * from PBT_OPD_ICD10D where pb_cmp_cd='1' and op_hn='2004030645' and icd10_diag_cd='E119'

select * from FNT_RECEPT_HEAD where pb_cmp_cd='1' and op_hn='1992010398' and op_vt_date='2016-03-17'


select * from FNT_RECEPT_detail where pb_cmp_cd='1' and fn_doc_no='2016054167' and fn_doc_type='003';-- and op_vt_date='2016-03-17'

select * from FNT_RECEPT_HEAD where pb_cmp_cd='1' and ip_an='2016002436'; --and op_vt_date='2016-03-17'

select * from FNT_RECEPT_detail where pb_cmp_cd='1' and fn_doc_no='2016059644' and fn_doc_type='003';-- and op_vt_date='2016-03-17'


select * from opm_pt_local where pb_cmp_cd='1' and op_hn_local='2005004218';
select count(*) from OPT_DOCUMENT_MEDIA where op_hn='2006006145' and pb_cmp_cd='1' and type_id=20;-- and ; --order by id;

select count(*) from OPT_DOCUMENT_MEDIA where op_hn='2010022331' and pb_cmp_cd='1' and type_id=20;-- and ; --order by id;
--delete from OPT_DOCUMENT_MEDIA where op_hn='2006006145' and pb_cmp_cd='1' and id=300533;
--2006006145

select * from PBM_DEPART

select * from FNM_CODE where fn_cd='111405'

select * from fnt_op_keep where pb_cmp_cd='1' and op_hn='2016030643'



select * from ConnectAccount

select * from  ipt_visit where ip_cmp_cd='1' and ip_an='2016003628';

update ipt_visit set show_sts='' where ip_cmp_cd='1' and ip_an='2016003628'


select * from OPT_VISIT where pb_cmp_cd='1' and op_hn='2002012258';

select * from OPT_VISIT where OPT_VISIT='1' and op_hn='2016003628';

select * from OPT_VISIT where pb_cmp_cd='1' and op_hn='2002012258' and op_vt_date='2016-04-22' and op_vt_no=198;

SELECT
    *
FROM OPT_assign
WHERE pb_cmp_cd='1'
    AND op_hn='2002012258'
    AND op_vt_date='2016-04-22'
    AND op_vt_no=198;

select * from OPT_assign where pb_cmp_cd='1' and op_hn='2002012258' and op_vt_date='2016-04-22' and op_vt_no=198;

update OPT_assign set op_asgn_fn_sts='' where pb_cmp_cd='1' and op_hn='2002012258' and op_vt_date='2016-04-22' and op_vt_no=198;


select * from syscat.views where viewname='V_INSOPDPAT_F13_NEW';

select * from V_INSOPDPAT_F13_NEW where pb_cmp_cd='6' and op_asgn_date between '2016-03-01' and '2016-03-31' order by op_asgn_date, op_asgn_no

select * from PBT_OPD_ICD10H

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
    --f.fn_pay_cd2='U'
    --AND
    d.fn_pay_sts=''
    AND d.op_hn<>''
    --AND d.fn_doc_type='003'
    --AND c.dr_cd<>'NODOC'
    and h.pb_cmp_cd='6' and h.op_asgn_date between '2016-03-01' and '2016-03-31'
    
    
create table DB2ADMIN.PBT_IPD_ICD9
(
 PB_CMP_CD VARCHAR (20) not null,
 IP_AN VARCHAR (20) not null,
 ICD9_DIAG_CD VARCHAR (15) not null,
 ICD9_DR_CD VARCHAR (15) not null,
 ICD9_DATE DATE,
 ID BIGINT default 0
);
alter table DB2ADMIN.PBT_IPD_ICD9
  add constraint PK577_1 primary key (PB_CMP_CD, ICD9_DIAG_CD, IP_AN);
alter table DB2ADMIN.PBT_IPD_ICD9
  add constraint REFPBT_OPD_ICD1177 foreign key (PB_CMP_CD           IP_AN)
  references DB2ADMIN.PBT_IPD_ICD10H(PB_CMP_CD           IP_AN);
create index PK577_1 on DB2ADMIN.PBT_IPD_ICD9 (PB_CMP_CD, ICD9_DIAG_CD, IP_AN);

ALTER TABLE DB2ADMIN.PBT_IPD_ICD9 DROP CONSTRAINT REFPBT_OPD_ICD1177;


select * from OPT_ASSIGN where pb_cmp_cd='1' and dr_cd='341299' and op_vt_date='2016-02-02';

select * from OPT_DOCUMENT_MEDIA where pb_cmp_cd='1' and op_hn='2003011538' order by id;

select * from opt_assign where pb_cmp_cd='1' and op_hn='2003011538';

SELECT
    ID,
    COMPANYCODE,
    HOSPITALNUMBER,
    VISITNUMBER,
    VISITDATE,
    ASSIGNNUMBER,
    ASSIGNDATE,
    DOCTORCODE,
    DOCTORCOMPANYCODE,
    TYPEID,
    DESCRIPTION,
    ORDERNUMBER,
    MEMO,
    STATUS,
    MEDIAID
FROM V_Doctor_Number
WHERE COMPANYCODE='1'
    AND HOSPITALNUMBER='2016016439'
    AND DOCTORCODE='341299' and VISITDATE='2016-02-25' order by ID desc
    
    
select * from opt_req_card

select * from OPT_ASSIGN where pb_cmp_cd='1' and op_hn='2015098695' and op_vt_date='2016-05-23';

update OPT_ASSIGN set op_asgn_fn_sts='' where pb_cmp_cd='1' and op_hn='2015098695' and op_vt_date='2016-05-23';


select * from OPT_VITALSIGN order by id desc

select * from opt_assign where pb_cmp_cd='1' and op_hn='2016050985' and op_vt_date='2016-06-23' and op_asgn_no=611

select * from OPT_VISIT where pb_cmp_cd='1' and op_hn='2016050985' and op_vt_date='2016-06-23' and op_vt_no=242

update opt_assign set ad_sts='', op_asgn_fn_sts='' where pb_cmp_cd='1' and op_hn='2016050985' and op_vt_date='2016-06-23' and op_asgn_no=305

update OPT_VISIT set op_vt_sts='' where pb_cmp_cd='1' and op_hn='2016050985' and op_vt_date='2016-06-23' and op_vt_no=242

2015062271

select * from opt_assign where pb_cmp_cd='1' and op_hn='2015062271' and op_vt_date='2016-06-24' and op_asgn_no=86

update opt_assign set ad_sts='', op_asgn_fn_sts='' where pb_cmp_cd='1' and op_hn='2015062271' and op_vt_date='2016-06-24' and op_asgn_no=86

update OPT_VISIT set op_vt_sts='' where pb_cmp_cd='1' and op_hn='2015062271' and op_vt_date='2016-06-24' and op_vt_no=48

s

select
* from IPT_VISIT where ip_cmp_cd='16' and ip_an='2016000042'

select * from OPT_VISIT where pb_cmp_cd='50' and op_vt_date='2016-09-03'

select * from opm_pt where op_ckup_costcenter

select * from EMM_EMPLOYEE where em_name='ข'


select * from EMM_EMPLOYEE where em_cd like '%.%' and em_type='D' order by em_cmp_cd

select * from

select * from PHM_DRUG where ph_ptucode<>''

select a.PB_CMP_CD, b.em_cd, b.em_dr_licno as dr_licno, b.em_name||'  '||b.em_sname as dr_name
from PBM_CMP a
left join EMM_EMPLOYEE b on (a.PB_CMP_CD=b.em_cmp_cd)
where b.em_cd='341299' and a.PB_CMP_CD='1'

select a.PB_CMP_CD, b.em_cd, b.em_dr_licno as dr_licno, b.em_name||'  '||b.em_sname as dr_name
from PBM_CMP a
left join EMM_EMPLOYEE b on (a.PB_CMP_CD=b.em_cmp_cd and b.em_cd=a.DR_CD)
where a.PB_CMP_CD='4'

drop view v_default_licno

create view v_default_licno
as
select a.PB_CMP_CD, b.em_cd, b.em_dr_licno as dr_licno, b.pb_pfx_des||' '|| b.em_name||'  '||b.em_sname as dr_name
from PBM_CMP a
left join EMM_EMPLOYEE b on (a.PB_CMP_CD=b.em_cmp_cd and b.em_cd=a.DR_CD)
--where a.PB_CMP_CD='4'

select * from syscat.functions where funcschema='DB2ADMIN' and funcname like '%DR%'

GETUSERDR

select * from PBM_CMP

select * from EMM_EMPLOYEE where

alter table PBM_CMP add DR_CD varchar(20) default ''

select * from EMM_EMPLOYEE where EM_CD='531004'


--update PBM_CMP set dr_cd='341299'

select * from PBM_CMP

update PBM_CMP set dr_cd='590212' where pb_cmp_cd='7';
update PBM_CMP set dr_cd='520911' where pb_cmp_cd='13';
update PBM_CMP set dr_cd='342502' where pb_cmp_cd='5';
update PBM_CMP set dr_cd='560565' where pb_cmp_cd='11';
update PBM_CMP set dr_cd='531004' where pb_cmp_cd='8';
update PBM_CMP set dr_cd='341654' where pb_cmp_cd='4';
update PBM_CMP set dr_cd='550202' where pb_cmp_cd='10';
update PBM_CMP set dr_cd='551005' where pb_cmp_cd='9';
update PBM_CMP set dr_cd='342287' where pb_cmp_cd='6';
update PBM_CMP set dr_cd='590242' where pb_cmp_cd='3';
update PBM_CMP set dr_cd='530513' where pb_cmp_cd='12';
update PBM_CMP set dr_cd='440011' where pb_cmp_cd='2';

select dr_cd ,GETUSERDR(pb_cmp_cd, dr_cd) as dr_name from pbm_cmp

select * from EMM_EMPLOYEE where em_name like 'ธนิต'


select * from EMM_EMPLOYEE where em_name like 'ปิ่นนภัส'


select * from EMM_EMPLOYEE where em_name like 'สุวินัย'

select * from syscat.views where viewname='V_DRUG_EXCEPT1_DEPART'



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

select * from EMM_EMPLOYEE where em_name like '%เทพ%'

select * from OPT_ASSIGN where pb_cmp_cd='2' and op_hn='2008099153' and op_vt_date='2017-01-07'

select * from

select440011


select pb_cmp_cd, op_hn_local, op_id_no, pt_name, ICD10_DIAG_CD, op_asgn_date, icd10_dr_cd, DR_NAME  from v_opchronic_show where pb_cmp_cd='2' and op_vt_date between '2017-01-07' and '2017-01-07' order by PB_CMP_CD, op_asgn_date, op_id_no, op_hn_local, ICD10_DIAG_CD

select * from syscat.views where viewname='V_OPCHRONIC_SHOW'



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
inner join OPT_ASSIGN e on(a.PB_CMP_CD=e.PB_CMP_CD and a.OP_VT_DATE=e.OP_VT_DATE and a.OP_VT_NO=e.OP_VT_NO and a.OP_VT_DATE=e.OP_VT_DATE)
inner join fnm_pay f on (f.FN_PAY_CD=e.FN_PAY_CD)
WHERE --a.pb_cmp_cd='1'
    --and a.op_vt_date between '2012-09-01' and '2012-09-30'
    --and      \
    f.FN_PAY_CD2='S' and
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
        like 'F21%' OR
        (
            a.icd10_diag_cd
        )
        like 'F22%' OR
        (
            a.icd10_diag_cd
        )
        like 'F23%' OR
        (
            a.icd10_diag_cd
        )
        like 'F24%' OR
        (
            a.icd10_diag_cd
        )
        like 'F25%' OR
        (
            a.icd10_diag_cd
        )
        like 'F26%' OR
        (
            a.icd10_diag_cd
        )
        like 'F27%' OR
        (
            a.icd10_diag_cd
        )
        like 'F28%' OR
        (
            a.icd10_diag_cd
        )
        like 'F29%'
    )
    AND b.op_id_no<>''


select * from PBM_CMP


select * from fnm_pay where fn_pay_cd2='U'


select * from FNT_RECEPT_HEAD;
select * from FNT_RECEPT_DETAIL;
select * from FNT_RECEPT_DETAIL;

select * from OPM_PT

select * from PBM_CMP


create view v_fn_doc_date
as
select a.pb_cmp_cd, a.FN_DOC_DATE, a.FN_DOC_NO, a.FN_DOC_TYPE, a.op_hn, d.op_hn_local, a.ip_an, sum(b.fn_paid_amt) as amount,
(c.pb_pfx_des||'  '|| c.op_name||'   '||c.op_sname) as patientname, a.FN_PAY_STS
from FNT_RECEPT_HEAD a
left join FNT_RECEPT_DETAIL b on (a.PB_CMP_CD=b.PB_CMP_CD and a.FN_DOC_NO=b.FN_DOC_NO and a.FN_DOC_TYPE=b.FN_DOC_TYPE)
left join OPM_PT c on(a.OP_HN=c.op_hn)
left join OPM_PT_LOCAL d on(d.OP_HN=a.op_hn and d.PB_CMP_CD=b.PB_CMP_CD)
--where a.pb_cmp_cd='2' and a.fn_doc_type='001' and a.fn_doc_date='2017-05-01'
group by a.pb_cmp_cd, a.op_hn, d.op_hn_local, a.ip_an, a.FN_PAY_STS, c.pb_pfx_des,
c.op_name, c.op_sname, a.FN_DOC_DATE, a.FN_DOC_NO, a.FN_DOC_TYPE
--order by  a.pb_cmp_cd, a.FN_DOC_DATE, a.FN_DOC_TYPE, a.FN_DOC_NO



select * from v_fn_doc_date where pb_cmp_cd='2' and fn_doc_type='001' and fn_doc_date between '2017-05-01' and '2017-05-05'
order by  pb_cmp_cd, FN_DOC_DATE, FN_DOC_TYPE, FN_DOC_NO