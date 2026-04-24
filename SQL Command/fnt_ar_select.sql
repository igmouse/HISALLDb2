drop table fnt_ar_head;

create table fnt_ar_head
(
       id bigint GENERATED ALWAYS AS IDENTITY (START WITH 1, INCREMENT BY 1, CACHE 20) primary key,
       pb_cmp_cd varchar(20) not null,
       fn_doc_date date not null,
       fn_doc_no varchar(20) not null,
       fn_doc_type varchar(20) not null,
       fn_assign_date date not null,
       ar_cd varchar(20) not null,
       fn_sts varchar(20) default '',
       pb_user_create varchar(20) not null,
       pb_user_last varchar(20) not null,
       pb_user_now varchar(20) not null,
       pb_now timestamp default current timestamp
);

create index pk_fnt_ar_head1 on fnt_ar_head(pb_cmp_cd, fn_doc_type, fn_doc_date, fn_doc_no, fn_sts);
--create index pk_fnt_ar_head2 on fnt_ar_head(pb_cmp_cd, pb_sts);

drop table fnt_ar_detail;

create table fnt_ar_detail
(
       id bigint GENERATED ALWAYS AS IDENTITY (START WITH 1, INCREMENT BY 1, CACHE 20) primary key,
       pb_cmp_cd varchar(20) not null,
       fn_doc_date date not null,
       fn_doc_no varchar(20) not null,
       fn_doc_type varchar(20) not null,
       op_hn varchar(20) not null,
       fn_paid_amt double default 0,
       fn_disc_amt double default 0,
       fn_sts varchar(20) default '',
       pb_user_create varchar(20) not null,
       pb_user_last varchar(20) not null,
       pb_user_now varchar(20) not null,
       pb_now timestamp default current timestamp
);

create index pk_fnt_ar_detail1 on fnt_ar_detail(pb_cmp_cd, fn_doc_type, fn_doc_date, fn_doc_no, op_hn, fn_sts);
--create index pk_fnt_ar_detail2 on fnt_ar_head(pb_cmp_cd, pb_sts);

delete from fnt_ar_head;
delete from fnt_ar_detail;

drop view vfnt_ar_head

create view vfnt_ar_head(pb_cmp_cd, fn_doc_date, fn_doc_type, fn_doc_no, ar_cd, ar_des, pb_now, billaddress, telephone, fn_assign_date)
as
select a.pb_cmp_cd, a.fn_doc_date, a.fn_doc_type, a.fn_doc_no, a.ar_cd,
b.firstname||' '||b.Name1 as ar_des, a.pb_now, b.billaddress, b.telephone, fn_assign_date
from fnt_ar_head a
left join bcar b on (a.AR_CD=b.code)

drop view vSearchFNTARHEAD;

create view vSearchFNTARHEAD(pb_cmp_cd, fn_doc_date, fn_doc_type, fn_doc_no, ar_cd,
ar_des, pb_now, billaddress, telephone, fn_assign_date, fn_STS, pb_user_now)
as
select a.pb_cmp_cd, a.fn_doc_date, a.fn_doc_type, a.fn_doc_no, a.ar_cd,
b.firstname||' '||b.Name1 as ar_des, a.pb_now, b.billaddress, b.telephone, fn_assign_date, a.fn_STS, a.PB_USER_NOW
from fnt_ar_head a
left join bcar b on (a.AR_CD=b.code)

create view vSearchFNTARDETAIL(pb_cmp_cd, fn_doc_date, fn_doc_type, fn_doc_no, fn_pay_amt, fn_disc_amt, fn_paid_amt, pt_name)
as
select pb_cmp_cd, fn_doc_date, fn_doc_type, fn_doc_no,
fn_paid_amt+fn_disc_amt as fn_pay_amt, fn_disc_amt, fn_paid_amt as fn_paid_amt,
(b.pb_pfx_des||' '||b.op_name||'  '||b.op_sname) as pt_name
from fnt_ar_detail a
left join opm_pt b on(b.op_hn=a.op_hn)


create view vSum_AMT_AR_Detail(pb_cmp_cd, fn_doc_date, fn_doc_type, fn_doc_no, fn_paid_amt)
as
select pb_cmp_cd, fn_doc_date, fn_doc_type, fn_doc_no, sum(fn_paid_amt) as fn_paid_amt from fnt_ar_detail
group by pb_cmp_cd, fn_doc_date, fn_doc_type, fn_doc_no

drop view vfnt_ar_detail

create view vfnt_ar_detail(pb_cmp_cd, fn_doc_date, fn_doc_type, fn_doc_no, fn_pay_amt, fn_disc_amt, fn_paid_amt, pt_name)
as
select pb_cmp_cd, fn_doc_date, fn_doc_type, fn_doc_no,
fn_paid_amt+fn_disc_amt as fn_pay_amt, fn_disc_amt, fn_paid_amt as fn_paid_amt,
(b.pb_pfx_des||' '||b.op_name||'  '||b.op_sname) as pt_name
from fnt_ar_detail a
left join opm_pt b on(b.op_hn=a.op_hn)

drop view vFnPayAmt

create view vFnPayAmt(pb_cmp_cd, fn_doc_date, fn_doc_type, fn_pay_amt, fn_disc_amt, fn_paid_amt, fn_STS)
as
select a.pb_cmp_cd, a.fn_doc_date, a.fn_doc_type,
sum(b.fn_paid_amt+b.fn_disc_amt) as fn_pay_amt, sum(b.fn_disc_amt) as fn_disc_amt, sum(b.fn_paid_amt) as fn_paid_amt, a.fn_STS
from fnt_ar_head a
left join fnt_ar_detail b on(a.PB_CMP_CD=b.pb_cmp_cd and a.FN_DOC_DATE=b.fn_doc_date
and a.FN_DOC_NO=b.fn_doc_no and a.FN_DOC_TYPE=b.fn_doc_type)
group by a.pb_cmp_cd, a.fn_doc_date, a.fn_doc_type, a.fn_STS


drop view vFnPaidListAmt;

create view vFnPaidListAmt(pb_cmp_cd, fn_doc_date, fn_doc_type, fn_doc_no, AR_CD, ar_des, fn_pay_amt, fn_disc_amt, fn_paid_amt, fn_STS)
as
select a.pb_cmp_cd, a.fn_doc_date, a.fn_doc_type, a.fn_doc_no, a.AR_CD, c.firstname||' '||c.name1 as ar_des,
sum(b.fn_paid_amt+b.fn_disc_amt) as fn_pay_amt, sum(b.fn_disc_amt) as fn_disc_amt, sum(b.fn_paid_amt) as fn_paid_amt, (case when a.fn_STS='CANCEL' then 'C' else a.fn_STS end) as fn_STS
from fnt_ar_head a
left join fnt_ar_detail b on(a.PB_CMP_CD=b.pb_cmp_cd and a.FN_DOC_DATE=b.fn_doc_date
and a.FN_DOC_NO=b.fn_doc_no and a.FN_DOC_TYPE=b.fn_doc_type)
left join bcar c on(c.code=a.ar_cd)
group by a.pb_cmp_cd, a.fn_doc_date, a.fn_doc_type, a.fn_doc_no, a.AR_CD, c.firstname, c.name1, a.fn_STS


where pb_cmp_cd='50' and ar_cd='530063' and fn_doc_type='005'

select * from fnt_ar_detail where pb_cmp_cd='50';
select * from fnt_ar_head where pb_cmp_cd='50'

select * from opm_pt

select * from fnt_recept_head where pb_cmp_cd='50' and  fn_doc_date='2011-10-11'

select * from pbm_ctrl_detail where pb_cmp_cd='50' and pb_run_cd like '%fn%'

update pbm_ctrl_detail set pb_run_no=1 where pb_cmp_cd='50' and pb_run_cd='FN_SUMMARY_AR_SELECT'

select * from  pbm_ctrl_detail where pb_cmp_cd='1' and pb_run_cd='FN_SUMMARY_AR_SELECT'

480303

select * from bcar

select a.*, '( ???????????? )' as amt_des from vfnt_ar_head a where a.pb_cmp_cd='50' and a.fn_doc_type='005' and a.fn_doc_no='2011000008'


select * from fnt_recept_head where pb_cmp_cd='50' and  fn_doc_date='2011-10-11'

select * from fnt_ar_head


select * from opm_pt where

select substr('', 1, 1) from opm_pt where op_hn='2011000012'

select * from opm_pt where op_hn='2011000012'

select * from fnt_pay_deposit

select * from SCM_USER_DETAIL where pb_power_fn_sts='1'

select * from emm_employee where em_cd like '370%'

select SC_PGM_USE, pb_user from SCM_USER_ACCESS where pb_user='530155' and pb_cmp_cd='50' and upper(SC_PGM_FORM_CD)='DOCUMENTFNOPDFRM' and upper(SC_PGM_ITEM_CD)='B_CANCEL' and SC_PGM_CD='HISALL'

select * from scm_user where pb_user='530155'


select
    a.fn_doc_date,
    a.pb_cmp_cd,
    a.op_hn,
    l.op_hn_local,
    a.ip_an,
    a.fn_doc_no,
    d.ip_adm_date,
    d.ip_adm_time,
    a.fn_doc_type,
    x.fn_doc_des,
    (b.pb_pfx_des||' '||b.op_name||' '||b.op_sname) as pt_name,
    (f.pb_pfx_des||' '||f.em_name||' '||f.em_sname) as now_name,
    (h.firstname||' '||h.name1||' '||h.code) as ar,
    k.fn_pay_des,
    s.pb_cmp_des,
    (s.pb_cmp_addr1||' '||s.pb_cmp_addr2) as pb_cmp_addr,
    '( ?????????????????????????????? )' as CurStr,
    '???????? . .' as user_name,
    (g.pb_pfx_des||' '||g.em_name||' '||g.em_sname||' ['||d.ip_att_dr1||']') as DR_DES,
    a.fn_pay_sts,
    (v.pb_pfx_des||' '||v.em_name||' '||v.em_sname) as fn_user,
    a.pb_now,
    h.billaddress,
    x.PB_DEP_DES,
    d.IP_ADM_TO_RM,
    d.ip_dischr_date,
    d.ip_dischr_time,
    a.pb_now,
    (
    case
        when (d.ip_dischr_date-d.ip_adm_date)=0
        then 1
        else timestampdiff(16, char(d.ip_dischr_date-d.ip_adm_date))
    end
    ) as hos_date ,
    d.ip_misc_memo,
    b.op_id_no
from fnt_recept_head a
left join
    opm_pt b on(b.op_hn=a.op_hn)
left join
    opm_pt_local l on(l.op_hn=a.op_hn
    and l.pb_cmp_cd=a.pb_cmp_cd)
left join
    fnm_document_type x on(x.fn_doc_type=a.fn_doc_type)
left join
    ipt_visit d on(d.ip_cmp_cd=a.pb_cmp_cd
    and d.op_hn=a.op_hn
    and d.ip_an=a.ip_an)
left join
    emm_employee f on(f.em_cmp_cd=a.pb_cmp_cd
    and f.em_cd=a.pb_user_now)
left join
    bcar h on(h.code=a.ar_cd)
left join
    fnm_pay k on(k.fn_pay_cd=a.fn_pay_cd)
left join
    pbm_cmp s on(s.pb_cmp_cd=a.pb_cmp_cd)
left join
    emm_employee g on(g.em_cmp_cd=d.ip_cmp_cd
    and g.em_cd=d.ip_att_dr1)
left join
    scm_user_detail u on(u.pb_user=a.pb_user_now
    and u.pb_cmp_cd=a.pb_cmp_cd)
left join
    emm_employee v on(v.em_cmp_cd=u.pb_cmp_cd
    and v.em_cd=u.em_cd)
left join
    pbm_depart x on(x.PB_DEP_CD=d.IP_ADM_TO_WARD
    and x.PB_DEP_CMP_CD=a.pb_cmp_cd)
where a.pb_cmp_cd='1'
    and a.fn_doc_no='2011166178'
    and a.fn_doc_type='003'
    and a.fn_doc_type<>'004'
    --and a.IP_AN<>''
order by a.fn_doc_no

select * from fnt_recept_detail

select * from  op_hn='2006040912'


select * from fnt_recept_detail


select
    a.IDX_DNO,
    a.fn_doc_no,
    b.fn_cd_des,
    b.fn_desthi,
    (a.fn_paid_amt+a.fn_disc_amt) as fn_paid_amt,
    a.fn_servchr_amt,
    a.fn_disc_amt,
    (a.fn_paid_amt) as fn_total
from fnt_recept_detail a
left join
    fnm_code b on (b.fn_cd=a.fn_cd)
where a.pb_cmp_cd='1'
    and a.fn_doc_no='2011166178'
    and a.fn_doc_type='003'
    and a.fn_doc_date='2011-11-16'
order by a.IDX_DNO

select * from DB2ADMIN.PBM_CTRL_DETAIL where pb_cmp_cd='1'


CREATE UNIQUE INDEX pk_FNT_RECEPT_H4
ON FNT_RECEPT_HEAD (pb_cmp_cd, fn_doc_date, fn_doc_no, fn_doc_type)

select * from fnt_recept_head

alter function ConvertTypeDate(@d datetime)
returns varchar(10)
as
begin
  return cast(year(@d) as varchar)+'-'+cast(month(@d) as varchar)+'-'+cast(day(@d) as varchar)
end

alter function ConvertTypeTime(@d datetime)
returns varchar(8)
as
begin
  return Convert(time, @d)
end


select dbo.ConvertTypeDate(getdate())

select '1' pb_cmp_cd, op_hn, rtrim(ltrim(OP_FATHER_NAME+OP_MOTHER_NAME)) op_hn_local, dbo.ConvertTypeDate(GETDATE()) op_opd_card_date,
dbo.ConvertTypeTime(GETDATE()) op_opd_card_time, 'MDR' op_dep_cd, 'MDR' op_his_dep_cd, dbo.ConvertTypeDate(GETDATE()) op_card_date,
'NORMAL' op_card_sts, 'OLD' op_NEW_STS, dbo.ConvertTypeTime(GETDATE()) op_card_time from opm_pt order by op_hn

select * from fnt_ar_head a;
select * from fnt_ar_detail;

select * from bcar

drop view vFnPayAmt

--create view vFnPayAmt(pb_cmp_cd, fn_doc_date, fn_doc_type, fn_doc_no, fn_pay_amt, fn_disc_amt, fn_paid_amt, fn_STS)
--as
--select a.pb_cmp_cd, a.fn_doc_date, a.fn_doc_type, a.fn_doc_no,
--sum(b.fn_paid_amt+b.fn_disc_amt) as fn_pay_amt, sum(b.fn_disc_amt) as fn_disc_amt, sum(b.fn_paid_amt) as fn_paid_amt, a.fn_STS
--from fnt_ar_head a
--left join fnt_ar_detail b on(a.PB_CMP_CD=b.pb_cmp_cd and a.FN_DOC_DATE=b.fn_doc_date
--and a.FN_DOC_NO=b.fn_doc_no and a.FN_DOC_TYPE=b.fn_doc_type)
--group by a.pb_cmp_cd, a.fn_doc_date, a.fn_doc_type, a.fn_doc_no, a.fn_STS


drop view vFnPaidListAmt;

create view vFnPaidListAmt(pb_cmp_cd, fn_doc_date, fn_doc_type, fn_doc_no, AR_CD, ar_des, fn_pay_amt, fn_disc_amt, fn_paid_amt, fn_STS)
as
select a.pb_cmp_cd, a.fn_doc_date, a.fn_doc_type, a.fn_doc_no, a.AR_CD, c.firstname||' '||c.name1 as ar_des,
sum(b.fn_paid_amt+b.fn_disc_amt) as fn_pay_amt, sum(b.fn_disc_amt) as fn_disc_amt, sum(b.fn_paid_amt) as fn_paid_amt, (case when a.fn_STS='CANCEL' then 'C' else a.fn_STS end) as fn_STS
from fnt_ar_head a
left join fnt_ar_detail b on(a.PB_CMP_CD=b.pb_cmp_cd and a.FN_DOC_DATE=b.fn_doc_date
and a.FN_DOC_NO=b.fn_doc_no and a.FN_DOC_TYPE=b.fn_doc_type)
left join bcar c on(c.code=a.ar_cd)
group by a.pb_cmp_cd, a.fn_doc_date, a.fn_doc_type, a.fn_doc_no, a.AR_CD, c.firstname, c.name1, a.fn_STS


select * from PBM_CMP

select * from fnt_recept_head where pb_cmp_cd='50' and fn_doc_type='005'

select * from vFnPayAmt where pb_cmp_cd='50' and fn_doc_date between '2011-12-15' and '2011-12-15' and fn_sts=''

select * from vFnPayAmt where pb_cmp_cd='50' and fn_doc_date between '2011-12-15' and '2011-12-15' and fn_sts='CANCEL'

'select * from vFnPayAmt where pb_cmp_cd=''50'' and fn_doc_date between ''2011-12-15'' and ''2011-12-15' and fn_sts=''

select * from fnt_ar_head

update fnt_ar_head set fn_sts=''