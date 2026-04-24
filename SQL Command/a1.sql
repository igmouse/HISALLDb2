select CompanyCode as "CompanyCode", LocalHospitalNumber as "LocalHospitalNumber", HospitalNumber as "HospitalNumber", Name as "Name",
Surname as "Surname", disease as "Disease" from v_PtName where CompanyCode='1' and LocalHospitalNumber='2013000101'


select * from opm_pt_local where pb_cmp_cd='1' and op_hn_local='2013000101'


select * from FNT_REG_CONTRACT

update FNT_REG_CONTRACT set OP_REG_NO = '22001832', OP_AR_CD = '60001', OP_REG_DATE = ''''''2015-04-24 00:00:00'''''', OP_EXPIRE_DATE = ''''''2015-04-29 00:00:00'''''', OP_PAY_IPD = 0.00, OP_PAY_OPD = 0.00, PB_USER_LAST = PB_USER_NOW, PB_USER_NOW = ''mrh'', OP_PAY_ER = 0.00, OP_PAY_ROOM = 0.00, OP_PAY_DF = 0.00, OP_PAY_SUMMARY = 0.00, PB_NOW = current timestamp where ROWORDER=16867