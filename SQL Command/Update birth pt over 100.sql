select * from opm_pt FETCH FIRST 10 ROW ONLY

select count(*)x,timestampdiff(256, char((current timestamp)-a.op_birth)) as ages ,a.op_id_no,a.*
from opm_pt a
where a.op_id_no <> '' and timestampdiff(256, char((current timestamp)-a.op_birth)) > 100
--FETCH FIRST 10 ROW ONLY

select count(*)
from opm_pt a
where
trim(a.op_id_no) <> ''
and
timestampdiff(256, char((current timestamp)-a.op_birth)) > 100


select a.op_birth,timestampdiff(256, char((current timestamp)-a.op_birth)) as ages ,a.op_id_no,a.op_hn
from opm_pt a
where
a.op_id_no <> ''
and
timestampdiff(256, char((current timestamp)-a.op_birth)) > 100



SELECT A.OP_BIRTH,TIMESTAMPDIFF(256, CHAR((CURRENT TIMESTAMP)-A.OP_BIRTH)) AS AGES ,A.OP_ID_NO,A.OP_HN
FROM OPM_PT A WHERE A.OP_ID_NO <> '' AND TIMESTAMPDIFF(256, CHAR((CURRENT TIMESTAMP)-A.OP_BIRTH)) > 100
and a.OP_ID_NO = '3101502087531'

--UPDATE OPM_PT SET OP_BIRTH = '1899-12-31-00.00.00' WHERE OP_HN = '1990000034' AND OP_ID_NO = '3101502087531'

                                          1991-03-02-08.30.00.000000
select current timestamp from dummy

select date(op_birth) xbi from opm_pt WHERE OP_HN = '1990000034' AND OP_ID_NO = '3101502087531'

select a.op_birth, a.* from opm_pt a where a.op_id_no = '3311000287698'



select * from v_jci_claim_opd a where a.pb_cmp_cd='1' and a.op_hn='2004030314' and a.op_vt_no=17 and a.op_vt_date='2019-01-08 00:00:00'
and a.op_asgn_no=17 and a.op_asgn_date='2019-01-08 00:00:00'


select * from v_jci_claim_er a where a.pb_cmp_cd='1' and a.op_hn='2004030314' and a.op_vt_no=17
and a.op_vt_date='2019-01-08 00:00:00' and a.op_asgn_no=17 and a.op_asgn_date='2019-01-08 00:00:00'