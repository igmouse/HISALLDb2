select * from OPT_VISIT where pb_cmp_cd='1' and op_hn='2008021204' and op_vt_date='2017-04-04'

select * from OPT_ASSIGN where pb_cmp_cd='1' and op_hn='2008021204' and op_vt_date='2017-04-04'

update OPT_VISIT set op_vt_sts='' where pb_cmp_cd='1' and op_hn='2008021204' and op_vt_date='2017-04-04'

update OPT_ASSIGN set ad_sts='', op_asgn_fn_sts='' where pb_cmp_cd='1' and op_hn='2008021204' and op_vt_date='2017-04-04'

select * from ipt_visit where ip_cmp_cd='1' and ip_an='2017002911'

update ipt_visit set show_sts='' where ip_cmp_cd='1' and ip_an='2017002911'


10

select * from OPT_ASSIGN where pb_cmp_cd='12' and op_hn='2017023642'

update OPT_ASSIGN set op_asgn_fn_sts='' where pb_cmp_cd='12' and op_hn='2017023642'


select * from FNT_IP_KEEP where pb_cmp_cd='2' and ip_an='2011000258' and fn_trn_date='2011-11-05'