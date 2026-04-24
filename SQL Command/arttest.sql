select * from syscat.views where viewname = 'V_JCI_AIA_MONTH'--'V_JCI_CLAIM_OPD'

create view v_jci_claim_opd
as select a.pb_cmp_cd, a.op_hn, c.op_hn_local, a.op_vt_no, a.OP_VT_DATE, a.OP_ASGN_NO, a.OP_ASGN_DATE,
d.op_name||'  '||d.op_sname as pt_name,
a.OP_CHIEF, d.op_id_no, d.op_birth, F_USER_NOW(a.pb_user_now, a.PB_CMP_CD) as user, date(current timestamp) as now,
d.op_tel,timestampdiff (256, char(current timestamp-d.op_birth)) as ages, f_address(a.OP_HN) as address,
FCreateQRCode(a.PB_CMP_CD, c.op_hn_local, a.OP_VT_DATE, a.OP_VT_no, a.OP_ASGN_DATE, a.OP_ASGN_NO, 23) AS QRCode, d.op_sex
from opt_assign a
left join opt_visit b on(b.pb_cmp_cd=a.pb_cmp_cd and b.op_hn=a.op_hn and a.op_vt_no=a.op_vt_no and a.OP_VT_DATE=b.op_vt_date)
left join opm_pt_local c on(c.pb_cmp_cd=a.pb_cmp_cd and c.OP_HN=a.op_hn)
left join opm_pt d on(d.OP_HN=a.op_hn)

select a.pb_uc_sts,a.* from fnm_pay a where fn_pay_des like '%กล้วยน้ำไท%'

select a.pb_uc_sts,a.* from fnm_pay a --where fn_pay_cd = ''

select a.pb_uc_sts,a.* from fnm_pay a where fn_pay_cd = '8'

select distinct fn_pay_cd2 from fnm_pay a where fn_pay_cd2 not in('S','U')

select len(บัตรหมดอายุ-)

select * from opm_pt where op_hn = '2008025504'

select timestampdiff (64, char(
    current timestamp-op_birth))  from opm_pt where op_hn = '2006040885'
    
select timestampdiff (64, char( current timestamp-op_birth)) agemonth from opm_pt where op_hn ='2018069391'

select a.op_birth from opm_pt a where a.op_hn ='2018069391'

select pb_user_now from opt_assign

select id,pb_cmp_cd,op_hn,op_vt_date,op_vt_no,op_asgn_date,op_asgn_no,op_pay_cd,
comment,pb_user_create,pb_user_last,pb_user_now from opt_assign_rigth


insert into opt_assign_rigth
(id,pb_cmp_cd, op_hn,
op_vt_date, op_vt_no,op_asgn_date,
op_asgn_no, op_pay_cd, comment,
pb_user_create, pb_user_last, pb_user_now)values
(3,''1'',''2013031933'',
''2018-08-07 00:00:00'',34,''2018-08-07 00:00:00'',
34,''M'',''จำเป็นต้องส่งเพราะ internet ใช้งานไม่ได้'',
''khs'',''khs'',''khs'')


select op_asgn_sts from opt_assign where op_asgn_sts <> ''

select current_date-1 days  from SYSIBM.SYSDUMMY1

SELECT * FROM OPT_ASSIGN_RIGTH

create view v_assign_rigth as(
select asgn.pb_cmp_cd, a.op_hn_local, rigth.op_hn, (b.pb_pfx_des||' '||b.op_name||' '||b.op_sname) as ptname,
rigth.op_pay_cd,c.fn_pay_des, asgn.op_asgn_no, asgn.op_asgn_date,asgn.op_asgn_time, rigth.comment
from opt_assign_rigth rigth
inner join opt_assign asgn on (asgn.op_asgn_no = rigth.op_asgn_no) and (asgn.op_asgn_date = rigth.op_asgn_date)
left join opm_pt_local a on asgn.op_hn = a.op_hn
left join opm_pt b on(b.op_hn=a.op_hn)
left join fnm_pay c on(asgn.fn_pay_cd = c.fn_pay_cd)
where op_asgn_sts <> 'CANCEL')

     drop view v_assign_rigth
     
select * from v_assign_rigth  order by op_pay_cd,  OP_ASGN_TIME

select * from v_assign_rigth
where pb_cmp_cd='1'
and timestamp(op_asgn_date,OP_ASGN_TIME) between '2018-08-07 17:57:00' and '2018-08-08 6:00:00'
order by op_asgn_date,  op_asgn_time

select * from PBM_DEPART where pb_dep_cd in( '330','333')


select count(*) from opt_nationid_true a

select LENGTH('วันเริ่มสิทธิ') from SYSIBM.SYSDUMMY1;

select * from syscat.tables where tabname like '%Document%';


select * from OPT_DOCUMENT_MEDIA where type_id = 1 and op_hn = '1992010398'

select * from ipt_visit where ip_an = '2018001409'

select * from OPM_TYPE

create view v_scan_ipd_info as(
select ipd.ip_cmp_cd,ipd.op_hn,ipd.ip_an, ipd.op_vt_date, ipd.op_vt_no, ipd.op_asgn_date, ipd.op_asgn_no,a.op_hn_local
from ipt_visit ipd
left join opm_pt_local a on ipd.op_hn = a.op_hn)
--where ipd.ip_an = '2018001409')

--drop view v_scan_ipd_info


select * from scm_user

select * from v_scan_ipd_info where ip_an = '2018001409' and ip_cmp_cd = '1'

select * from v_scan_ipd_info where ip_cmp_cd= '1' and ip_an = '2018001409'

--2015002583



select id_new, id_old, name, CAST('''' AS CHAR(150)) chkname, CAST('''' AS CHAR(150)) chkname2 from opt_nationid_true where id_new like '145%'