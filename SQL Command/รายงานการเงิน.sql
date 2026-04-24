select * from v_opddrbenifit where pb_cmp_cd='1' and op_vt_date='2018-09-11'  order by op_vt_date, op_vt_no, op_hn;

select * from v_ipddrbenifit where pb_cmp_cd='1' and fn_doc_date='2018-09-11' and dr <> '' order by op_vt_date, op_vt_no, op_hn;


select 'รายงานค่าแพทย์ OPD' as title, 'ตั้งแต่วันที่ 12/09/2018 ถึงวันที่ 12/09/2018' as title_date,
a.* from v_opddrbenifit a where a.pb_cmp_cd='1' and a.op_vt_date between '2018-09-12' and '2018-09-12'
order by a.op_vt_date, a.op_vt_no, a.op_hn

select 'รายงานค่าแพทย์ OPD' as title, 'ตั้งแต่วันที่ 12/09/2018 ถึงวันที่ 13/09/2018' as title_date, a.* from v_opddrbenifit a where a.pb_cmp_cd='1' and a.op_vt_date between '2018-09-12' and '2018-09-12'  order by a.op_vt_date, a.op_vt_no, a.op_hn

select 'รายงานค่าแพทย์ IPD' as title, 'ตั้งแต่วันที่ 12/09/2018 ถึงวันที่ 12/09/2018' as title_date from pbm_cmp where pb_cmp_cd='1'

select * from v_ipddrbenifit where pb_cmp_cd='1' and fn_doc_date between '2018-09-12' and '2018-09-12'  order by op_vt_date, op_vt_no, op_hn


select distinct IP_CMP_CD, IP_AN, OP_HN, OP_HN_LOCAL, PTNAME, SHOW_STS, IP_DISCHR_STS_CD, IP_ADN_TO_WARD_DES
from v_fin_ip_search_rpt2_3 where ip_cmp_cd ='1' and fn_trn_date between '2018-09-13' and '2018-09-13'
and ip_dischr_sts_cd='' order by ip_adn_to_ward_des, ip_an

select * from v_fin_detail_ipd where ip_an='2018006030' and pb_cmp_cd='1' and FN_TRN_DATE
between '2018-09-13' and '2018-09-13' order by FN_TRN_DATE

select * from emm_employee

select * from v_fin_haed1 where pb_cmp_cd='1' and op_vt_date between '2018-09-13' and '2018-09-13'
order by fn_pay_des,fn_doc_date

select * from v_fin_haed1_ipd where pb_cmp_cd='1' and fn_doc_date between '2018-09-19' and '2018-09-19'
order by fn_pay_des,fn_doc_date

select * from v_fin_detail a

select * from fnt_recept_head

select sum(b.fn_paid_amt) sumpaid from fnt_recept_head a
inner join fnt_recept_detail b on  a.pb_cmp_cd=b.pb_cmp_cd
AND a.fn_doc_no=b.fn_doc_no
AND a.fn_doc_type=b.fn_doc_type
where a.pb_cmp_cd='1' and a.FN_PAY_STS='' and a.FN_DOC_TYPE in ('001', '002', '003') and a.fn_doc_date between '2018-09-19' and '2018-09-20' and a.ip_an <> ''

select * from v_fin_ip_search_rpt2_3
where ip_cmp_cd = '1' and fn_trn_date between '2018-09-24' and '2018-09-24 '
order by ip_adn_to_ward_des, ip_an


select * from v_fin_detail_ipd where 0=1

select * from v_fin_detail_ipd_sch where pb_cmp_cd='17' and FN_TRN_DATE between '2018-01-01' and '2018-01-30' order by pb_cmp_cd, pb_req_no


select * from v_fin_detail_ipd_sch where pb_cmp_cd='17'
and fn_trn_date between '2018-09-01' and '2018-09-24'order by pb_cmp_cd, pb_req_no

select * from v_fin_detail_ipd_sch where pb_req_no in( '2018000805','2018000804') order by fn_trn_date

select length('QR_AN_2011003826') from dummy

select  * from ipt_visit fetch first rows only

select * from pbm_cmp

select distinct c.op_hn_local, (b.PB_PFX_DES||' '||b.op_name||' '||b.OP_SNAME) as ptname
from ipt_visit a
left join opm_pt b on(b.op_hn=a.op_hn)
left join opm_pt_local c on(c.op_hn=a.op_hn and c.pb_cmp_cd=a.ip_cmp_cd)
where a.ip_an='1200700055'


select * from opt_visit where op_hn = '2002027830'

select * from SCM_USER where


select a.df+a.other priceother,a.df+a.room rprice,a.* from v_claim_oparation  a where a.pb_cmp_cd='1' and a.fn_doc_no='2018023152' and a.fn_doc_type='002'

select '21' AS X,A.* from v_claim_oparation  a where a.pb_cmp_cd='1' and a.fn_doc_no='2018023152' and a.fn_doc_type=''

select * from v_claim_oparation  a where a.pb_cmp_cd='1' and a.fn_doc_no='2018000273' and a.fn_doc_type='002'


select * from pbm_depart  where pb_dep_cd = '330'


2018007865

create view v_fin_detail_ipd_sch
as
SELECT
    a.pb_cmp_cd,
    a.ip_an,
	ptname(a.op_hn) as ptname,
    a.OP_HN,
    a.FN_TRN_DATE,
    a.FN_TRN_TIME,
    a.fn_cd,
    b.fn_desthi,
    a.PB_REQ_NO,
    sum(a.FN_AMT) AS total
FROM fnt_ip_keep a
LEFT JOIN
    fnm_code b ON(b.fn_cd=a.fn_cd)
--WHERE
    --a.ip_an='2018000065'
    --AND a.pb_cmp_cd='16'
GROUP BY a.pb_cmp_cd,
    a.ip_an,
    a.op_hn,
    a.FN_TRN_DATE,
    a.FN_TRN_TIME,
    a.fn_cd,
    b.fn_desthi,
    a.PB_REQ_NO

drop view v_fin_detail_ipd_sch

create view v_fin_detail_ipd_sch
as
SELECT
    a.pb_cmp_cd,
    a.ip_an,
	ptname(a.op_hn) as ptname,
    a.OP_HN,
    d.op_hn_local,
    a.FN_TRN_DATE,
    a.FN_TRN_TIME,
    a.fn_cd,
    b.fn_desthi,
    a.PB_REQ_NO,
    sum(a.FN_AMT) AS total
FROM fnt_ip_keep a
LEFT JOIN
    fnm_code b ON(b.fn_cd=a.fn_cd)
left join opm_pt c on (a.op_hn=c.op_hn)
left join opm_pt_local d on (a.pb_cmp_cd=d.pb_cmp_cd and a.OP_HN=d.op_hn)
--WHERE
    --a.ip_an='2018000065'
    --AND a.pb_cmp_cd='16'
GROUP BY a.pb_cmp_cd,
    a.ip_an,
    a.op_hn,
    a.FN_TRN_DATE,
    a.FN_TRN_TIME,
    a.fn_cd,
    b.fn_desthi,
    a.PB_REQ_NO,
    d.op_hn_local


select * from syscat.views where viewname='V_FIN_DETAIL_IPD_SCH'


select 0 orSequence,a.df+a.other priceother,a.df+a.room rprice,a.* from v_claim_oparation a
where a.pb_cmp_cd='1'and a.fn_doc_no='2018219862' and a.fn_doc_type='003'


select 'sadfsdfsdaf' codekeyin,'12,345.00' drvalue,0 orSequence, a.df+a.other priceother,a.df+a.room rprice,a.* from v_claim_oparation a
where a.pb_cmp_cd='1' and a.fn_doc_no='2018241310' and a.fn_doc_type='003'

select '' codekeyin,'0.00' drvalue,0 orSequence, a.df+a.other priceother,a.df+a.room rprice,a.* from v_claim_oparation a
where a.pb_cmp_cd='1' and a.fn_doc_no='2018036231' and a.fn_doc_type='002'

select '' codekeyin,'0.00' drvalue,1 orSequence, COALESCE (a.df,0)+COALESCE (a.other,0) priceother,COALESCE (a.df,0)+COALESCE (a.room,0) rprice,a.* from v_claim_oparation a
where a.pb_cmp_cd='1' and a.fn_doc_no='2018036231' and a.fn_doc_type='002'

select * from EMM_EMPLOYEE where em_name like '%ณัฐพล%' and em_cmp_cd='1'