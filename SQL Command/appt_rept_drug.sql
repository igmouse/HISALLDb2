select * from opm_pt where op_hn='2006000001'

SELECT (C.PB_PFX_DES||' '||C.OP_NAME||' '||C.OP_SNAME) AS PTNAME,D.OP_HN_LOCAL,A.* FROM AMT_HEAD A
LEFT JOIN AMT_DETAIL B ON(B.AM_REQ_NO=A.AM_REQ_NO)
LEFT JOIN OPM_PT C ON(C.OP_HN=A.OP_HN)
LEFT JOIN OPM_PT_LOCAL D ON(D.PB_CMP_CD=A.PB_CMP_CD AND D.OP_HN=A.OP_HN)
'WHERE A.AM_STS<>''CANCEL'' AND A.PB_CMP_CD='''+USER.PB_CMP_CD+''' AND A.AM_XSTART BETWEEN '+
              QTDBDMY(FRMREGNEW.DE_START.DATE, '00:00:00', ' AND ')+
              QTDBDMY(FRMREGNEW.DE_END.DATE, '23:59:59', ' ')+DEPARTMENTCODE+
              ' ORDER BY A.AM_TO_DR_CD, D.OP_HN_LOCAL, A.AM_REQ_NO ';
FETCH FIRST 2 ROW ONLY


select ' รายงานการนัดรับยา  ' as Title, ('นัดวันที่ 31/01/2019') as op_asgn_date from opm_pt where op_hn='2006000001'


SELECT (C.PB_PFX_DES||' '||C.OP_NAME||' '||C.OP_SNAME) AS PTNAME,D.OP_HN_LOCAL,A.*
FROM AMT_HEAD A LEFT JOIN AMT_DETAIL B ON(B.AM_REQ_NO=A.AM_REQ_NO)
LEFT JOIN OPM_PT C ON(C.OP_HN=A.OP_HN)
LEFT JOIN OPM_PT_LOCAL D ON(D.PB_CMP_CD=A.PB_CMP_CD AND D.OP_HN=A.OP_HN)
WHERE A.AM_STS<>'CANCEL' AND A.PB_CMP_CD='1'
AND DATE(A.AM_XSTART) = '2019-01-31 00:00:00'
--and a.OP_HN = '2018010241'
and time(a.PB_NOW) >'22:00'
ORDER BY A.AM_REQ_NO



select * from ipt_visit  order by op_vt_date desc   FETCH FIRST 100 ROW ONLY





an = 2019000009  มนตรีสร้อยงาาน
scan นางจรัสศรี เรื่องฤทธิ์


select distinct c.op_hn_local, (b.PB_PFX_DES||' '||b.op_name||' '||b.OP_SNAME) as ptname
from ipt_visit a
left join opm_pt b on(b.op_hn=a.op_hn)
left join opm_pt_local c on(c.op_hn=a.op_hn and c.pb_cmp_cd=a.ip_cmp_cd)
where a.ip_an='2019000009' and a.ip_cmp_cd = '1'

select * from opm_pt_local where op_hn_local = '2016027454'  and pb_cmp_cd = '1'

select * from opm_pt where op_hn = '2016068467'

select a.op_hn_local,a.* from ipt_visit a where a.ip_an = '2019000009'  and a.ip_cmp_cd = '1'



SELECT * FROM OPT_RIGTH

