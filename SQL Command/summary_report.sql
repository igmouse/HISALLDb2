select a.pb_cmp_cd, a.op_hn, a.op_vt_date, a.op_vt_no, a.op_asgn_date, a.op_asgn_no from table(f_chonic_jci('1', date('2018-01-01'), date('2018-05-30'))) a


inner join ipt_visit b on a.op_hn = b.OP_HN
where  b.ip_adm_date between '2018-01-01' and '2018-05-30'

select * from ipt_visit a where a.IP_CMP_CD='1' and a.OP_HN='2015095377'  and ip_adm_date between '2018-01-01' and '2018-05-30'

select * from ipt_visit a where a.IP_CMP_CD='1' and a.OP_HN='1993034253'  and ip_adm_date between '2018-01-01' and '2018-05-30'


select op_hn,op_hn_local from ipt_visit where ip_an = '2018001636'



select * from v_is_kidny where pb_cmp_cd='1' and  op_hn='1992010398' and OP_VT_DATE between '2018-01-01' and '2018-05-30' FETCH FIRST 1 ROWS ONLY;

select * from v_is_stroke where pb_cmp_cd='1' and  op_hn='1992010398' and OP_VT_DATE between '2018-01-01' and '2018-05-30' FETCH FIRST 1 ROWS ONLY;

select distinct a.icd10_diag_cd, a.pb_icd10_des from table(f_icd10_opd_summ('1', '1992010398', date('2018-01-18 00:00:00'), date('2018-04-18 00:00:00'))) as a order by a.icd10_diag_cd

select distinct a.icd10_diag_cd, a.pb_icd10_des from table(f_icd10_opd_summ('1', '1992023568', date('2017-12-22 00:00:00'), date('2018-03-22 00:00:00'))) as a order by a.icd10_diag_cd

ipt hn 2015095377

opd hn 1993034253        2012041593


select getuser('1', 'E475004') from pbm_cmp where pb_cmp_cd='1'

select getuser('1', 'khs') from pbm_cmp where pb_cmp_cd='1'

select * from scm_user where pb_user = '450145'    45014526921

select * from emm_employee where em_name like 'ธเน%'

select 'วันที่พิมพ์ : 1/6/2018 ' printdate from dummy


insert into SCM_USER_ACCESS(pb_user, pb_cmp_cd, sc_pgm_cd, sc_pgm_form_cd, sc_pgm_item_cd, sc_pgm_use)
values('khs', '1', 'HISMEDRECORD', 'SEARCHREGDAILY', 'OPDCARD', '1');

insert into SCM_USER_ACCESS(pb_user, pb_cmp_cd, sc_pgm_cd, sc_pgm_form_cd, sc_pgm_item_cd, sc_pgm_use)
values('khs', '1', 'HISMEDRECORD', 'REGVIEW', 'REGPRINT', '1');


select * from SCM_PROGRAM where sc_pgm_cd='HISMEDRECORD';
select * from SCM_PROGRAM_FORM where sc_pgm_cd='HISMEDRECORD';
select * from SCM_PROGRAM_ITEM


select * from scm_user_access where pb_user = 'khs'and (sc_pgm_item_cd = 'OPDCARD')

select * from scm_user_access where pb_user = 'khs'and pb_cmp_cd = '1' and sc_pgm_cd = 'HISALL' and sc_pgm_form_cd = 'REGVIEW' and (sc_pgm_item_cd = 'REGPRINT')

select * from scm_user_access where pb_user = 'khs'and pb_cmp_cd = '1' and sc_pgm_cd = 'HISALL' and sc_pgm_form_cd = 'SEARCHREGDAILY' and (sc_pgm_item_cd = 'OPDCARD')

update scm_user_access set sc_pgm_use = '1' where pb_user = 'khs'and pb_cmp_cd = '1' and sc_pgm_cd = 'HISALL' and sc_pgm_form_cd = 'SEARCHREGDAILY' and (sc_pgm_item_cd = 'OPDCARD')

update scm_user_access set sc_pgm_use = '1' where pb_user = 'khs'and pb_cmp_cd = '1' and sc_pgm_cd = 'HISALL' and sc_pgm_form_cd = 'REGVIEW' and (sc_pgm_item_cd = 'REGPRINT')


select * from opt_pt_local_log

select * from SCM_USER_ACCESS where SC_PGM_CD='HISALL' and sc_pgm_form_cd='frmAutoFinance' and sc_pgm_item_cd='bAutoFinance' and pb_user='480075';

select * from scm_user where pb_user =  '480075'

  select SC_PGM_USE from SCM_USER_ACCESS where pb_user='1'
and pb_cmp_cd=''' + user.pb_cmp_cd +
        ''' and upper(SC_PGM_FORM_CD)=''' + SC_PGM_FORM_CD +
        ''' and upper(SC_PGM_ITEM_CD)=''' + SC_PGM_ITEM_CD +
        ''' and SC_PGM_CD=''HISALL''';



select SC_PGM_USE from SCM_USER_ACCESS where pb_user='480075' and pb_cmp_cd='24' and upper(SC_PGM_FORM_CD)='FRMAUTOFINANCE' and upper(SC_PGM_ITEM_CD)='BAUTOFINANCE' and SC_PGM_CD='HISALL'

select idx_hno from fnt_recept_head where pb_cmp_cd='24' and op_hn='2018023009' and op_vt_date='2018-12-02 00:00:00' and op_vt_no=2 and op_asgn_date='2018-12-02 00:00:00' and op_asgn_no=2 and fn_pay_sts<>'CANCEL'