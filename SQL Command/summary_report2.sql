select * from ipt_visit a where a.IP_CMP_CD='1' and a.OP_HN='2018001172'  and ip_adm_date between '2017-01-01' and '2017-05-30'

select * from opt_visit where op_vt_date = '2018-12-06'

select * from PBT_OPD_ICD10D where op_hn = '1999009527'

select CAST(a.OP_DX AS VARCHAR(25))||':'||a.OP_DX2||':'||a.OP_DX3||':'||a.OP_DX4||':'||a.OP_DX5 all_op_dx, a.*
from opt_assign a where a.op_hn = '1999009527'
and (CAST(a.OP_DX AS VARCHAR(100)) <> '') or (a.OP_DX2 <> '') or (a.OP_DX3 <> '') or (a.OP_DX4 <> '') or (a.OP_DX5 <> '')

select * from opt_visit where op_hn = '1999009527'

select * from ipt_visit where op_hn = '1999009527'

                            1997021241

select * from PBT_IPD_ICD9

select * from PBT_IPD_ICD10H where op_hn = '1997021241'

select * from PBT_IPD_ICD10D

select * from AssignSlip1