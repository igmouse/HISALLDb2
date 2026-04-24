select * from syscat.functions where funcschema='DB2ADMIN'

select * from syscat.functions where funcschema='DB2ADMIN'

drop function FCreateQRCode;

create function FCreateQRCode(apb_cmp_cd varchar(20), aop_hn_local varchar(20), aop_vt_date date,
aop_vt_no int, aop_asgn_date date, aop_asgn_no int, atype int)
returns varchar(100)-- table(pb_cmp_cd varchar(20), op_hn_local varchar(20), PatientName varchar(255), QRCode varchar(100))
LANGUAGE SQL
BEGIN ATOMIC
    return (GENERATE_STRING0(apb_cmp_cd, 2, '0')||GENERATE_STRING0(ltrim(rtrim(char(atype))), 3, '0')
           ||GENERATE_STRING0(ltrim(rtrim(char(aop_hn_local))), 10, '0')||GENERATE_STRING0(ltrim(rtrim(F_FmtYYMMDD(aOP_VT_DATE))), 6, '0')
           ||GENERATE_STRING0(ltrim(rtrim(char(aOP_VT_no))), 4, '0')||GENERATE_STRING0(ltrim(rtrim(F_FmtYYMMDD(aOP_ASGN_DATE))), 6, '0')
           ||GENERATE_STRING0(ltrim(rtrim(char(aOP_ASGN_NO))), 4, '0'));
end


create function F_DRDES(aDR_CMP_CD varchar(20), adr_cd varchar(20))
returns varchar(255)
begin atomic
  return (select pb_pfx_des||'  '||em_name||'   '||em_sname from EMM_EMPLOYEE where em_cmp_cd=aDR_CMP_CD and em_cd=adr_cd);
end

create function F_departDES(aPB_DEP_CMP_CD varchar(20), aPB_DEP_CD varchar(20))
returns varchar(255)
begin atomic
  return (select pb_dep_des from PBM_DEPART where PB_DEP_CMP_CD=aPB_DEP_CMP_CD and PB_DEP_CD=aPB_DEP_CD);
end

create function F_RIGTHDES(aPay varchar(20))
returns varchar(255)
begin atomic
  return (select fn_pay_des from FNM_PAY where fn_pay_cd=aPay);
end

drop view AssignSlip

create view AssignSlip(PB_CMP_CD, OP_HN, OP_VT_NO, OP_VT_DATE, OP_ASGN_NO, OP_ASGN_DATE,
DR_DES, dep_des, RIGTH_DES, OP_ASGN_DATETIME, PtName, op_hn_local_Show, op_hn_local, op_birth, op_birth_show, ToDate, QRCode,
op_sex)
as
select a.PB_CMP_CD, a.OP_HN, a.OP_VT_NO, a.OP_VT_DATE, a.OP_ASGN_NO, a.OP_ASGN_DATE, F_DRDES(a.DR_CMP_CD, a.DR_CD) as DR_DES,
F_departDES(a.PB_DEP_CMP_CD, a.PB_DEP_CD) as dep_des,
F_RIGTHDES(a.FN_PAY_CD) as RIGTH_DES, char(a.OP_ASGN_DATE, local)||' '||char(a.OP_ASGN_TIME, local) as OP_ASGN_DATETIME,
b.pb_pfx_des||' '||b.op_name||'  '||b.op_sname as  PtName,
F_HN_CONVERT(c.op_hn_local) as op_hn_local_Show, c.op_hn_local, b.op_birth, char(date(b.op_birth), local) as op_birth_show, current date as ToDate,--b.pb_pfx_des, b.op_name, b.op_sname
FCreateQRCode(a.PB_CMP_CD, c.op_hn_local, a.OP_VT_DATE, a.OP_VT_no, a.OP_ASGN_DATE, a.OP_ASGN_NO, 1) as QRCode,
b.op_sex
from OPT_ASSIGN a
left join opm_pt b on(a.OP_HN=b.op_hn)
left join opm_pt_local c on(a.PB_CMP_CD=c.PB_CMP_CD and a.OP_HN=c.op_hn)



select date(op_birth) as op_birth, current date as ToDate from OPM_PT where op_hn=''

select * from AssignSlip where pb_cmp_cd='1' and op_hn='2014000001'

select * from syscat.views where viewname='ASSIGNSLIP'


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
        op_sex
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
    b.op_sex
FROM OPT_ASSIGN a
LEFT JOIN
    opm_pt b ON(a.OP_HN=b.op_hn)
LEFT JOIN
    opm_pt_local c ON(a.PB_CMP_CD=c.PB_CMP_CD
    AND a.OP_HN=c.op_hn)
    
select * from FNM_PAY
    
select a.op_asgn_no, b.FN_PAY_DES from opt_assign a
left join fnm_pay b on(a.FN_PAY_CD=b.fn_pay_cd)
where a.pb_cmp_cd='1' and a.op_hn='2014000001' and a.OP_VT_DATE

left join FNM_PAY

select * from SCM_USER_DETAIL

select * from IPT_VISIT

select * from


select * from ipd_claim_p1_uc where an='2015007178' and pb_cmp_cd='1' and fn_doc_type='003' and fn_doc_no='2015150175'


select * from ipd_claim_p1_uc where an='2015007178' and pb_cmp_cd='1' and fn_doc_type='003' and fn_doc_no='2015150175'

select * from syscat.functions where funcname='F_DRUG_OPD_SUMMERY'


select * from opm_pt_local

--alter table opm_pt_local add op_evaluation varchar(20) default ''

--alter table opm_pt_local add op_educate varchar(20) default ''

select * from opt_visit where pb_cmp_cd='25'

select * from PBM_CTRL_DETAIL where pb_cmp_cd='25'

select * from LBT_HEAD where pb_cmp_cd='1' and lb_req_date='2015-01-12'

SELECT * FROM LBT_DETAIL WHERE pb_cmp_cd='1'  AND LB_REQ_NO='2015002316'

select * from LBT_HEAD where pb_cmp_cd='1' and lb_req_date='2016-01-19' and op_hn='2016008141'

SELECT * FROM LBT_DETAIL WHERE pb_cmp_cd='1'  AND LB_REQ_NO='2016004630'

UPDATE LBT_DETAIL SET PB_REC_CD='' WHERE pb_cmp_cd='1'  AND LB_REQ_NO='2016004630'

update LBT_HEAD set PB_REC_CD='' where pb_cmp_cd='1' and lb_req_date='2016-01-19' and op_hn='2016008141'


select * from OPT_ASSIGN where pb_cmp_cd='1' and op_hn='2016008141' and op_vt_no=518

update OPT_ASSIGN set op_asgn_fn_sts='' where pb_cmp_cd='1' and op_hn='2016008141' and op_vt_no=518



select * from opm_pt_local where pb_cmp_cd='1' and op_hn_local='2014026002'

update opm_pt_local set op_card_sts='NORMAL' where pb_cmp_cd='1' and op_hn_local='2014026002'

select * from ipt_visit where ip_cmp_cd='1' and ip_an='2016000546'


update ipt_visit set show_sts='Y' where ip_cmp_cd='1' and ip_an='2016000546'

select * from OPM_TYPE


insert into opm_type(Description, Description1, order_number)values('ประหวัดเก่า(<ปี 2014)', 'ประหวัดเก่า(<ปี 2014)', 17);

insert into opm_type(Description, Description1, order_number, code)values('Refer', 'Refer', 28, '28');