create function oprefer_opd(ipb_cmp_cd varchar(20), iop_hn varchar(20), iop_vt_date date,
iop_vt_no int, iop_asgn_date date, iop_asgn_no int)
returns table (pb_nsho_id, d.op_hn_local, a.OP_ASGN_DATE, a.OP_ASGN_NO, f.op_asgn_time, c.op_id_no, c.pb_pfx_des, c.op_name, c.op_sname,
case when op_sex='ชาย' then 1 else 2 end as sex, c.op_birth, f.op_chief


drop view v_oprefer_opd

create view v_oprefer_opd
(pb_cmp_cd, FN_DOC_NO, FN_DOC_TYPE, pb_nsho_id, op_hn, op_hn_local,
op_vt_date, op_vt_no, OP_ASGN_DATE, OP_ASGN_NO, op_asgn_time, op_id_no,
pb_pfx_des, op_name, op_sname, sex, op_birth, op_chief, nsho_refer)
as
select
a.pb_cmp_cd, a.FN_DOC_NO, a.FN_DOC_TYPE, e.pb_nsho_id, a.op_hn, d.op_hn_local,
a.op_vt_date, a.op_vt_no, a.OP_ASGN_DATE, a.OP_ASGN_NO, f.op_asgn_time, c.op_id_no, c.pb_pfx_des, c.op_name, c.op_sname,
case when op_sex='ชาย' then 1 else 2 end as sex, c.op_birth, f.op_chief, h.pb_nsho_id as nsho_refer
from
fnt_recept_head a
--left join fnt_recept_detail b on(b.pb_cmp_cd=a.pb_cmp_cd and
--b.fn_doc_no=a.fn_doc_no and b.fn_doc_type=a.fn_doc_type)
left join opm_pt c on(c.op_hn=a.op_hn)
left join fnm_pay g on(g.fn_pay_cd=a.fn_pay_cd)
left join pbm_cmp h on(h.pb_cmp_cd=g.pb_cmp_cd)
left join opm_pt_local d on(d.pb_cmp_cd=a.pb_cmp_cd and d.op_hn=a.op_hn)
left join pbm_cmp e on(e.pb_cmp_cd=a.pb_cmp_cd)
left join opt_assign f on(f.pb_cmp_cd=a.pb_cmp_cd and f.op_hn=a.op_hn and f.op_vt_date=a.op_vt_date
and f.op_vt_no=a.op_vt_no and f.op_asgn_date=a.op_asgn_date and f.op_asgn_no=a.op_asgn_no)
where a.IP_AN=''
--where a.PB_CMP_CD='1' and a.op_hn='2006028934'

alter table fnm_pay add pb_cmp_cd varchar(20) default '';

select * from v_oprefer_opd where PB_CMP_CD='1' and op_hn='2002018110' and fn_doc_type='003' and fn_doc_no='2012056872'

select * from PBT_OPD_ICD10H where PB_CMP_CD='1' and op_hn='2002018110' and OP_VT_DATE=''

select * from PBT_OPD_ICD10D

select * from PBT_OPD_ICD9 where pb_cmp_cd='1' and op_vt_date='2012-04-08'


select * from OPT_ASSIGN

select * from opm_pt

drop table FNM_EXPEND_GRP_OPREFER;

create table DB2ADMIN.FNM_EXPEND_GRP_OPREFER
(
 ID BIGINT GENERATED ALWAYS AS IDENTITY (START WITH 1, INCREMENT BY 1, CACHE 20),
 FN_EXPGRP_CD VARCHAR (20) not null,
 FN_EXPGRP_DES VARCHAR (100) default '' not null,
 PB_USER_CREATE VARCHAR (20) default '',
 PB_USER_LAST VARCHAR (20) default '',
 PB_USER_NOW VARCHAR (20) default '',
 PB_NOW TIMESTAMP default CURRENT TIMESTAMP
);

create index FNM_EXPEND_OPR1 on FNM_EXPEND_GRP_OPREFER (FN_EXPGRP_CD);

insert into FNM_EXPEND_GRP_OPREFER(FN_EXPGRP_CD, FN_EXPGRP_DES)values('', '');

insert into FNM_EXPEND_GRP_OPREFER(FN_EXPGRP_CD, FN_EXPGRP_DES)values('2', 'อวัยวะเทียม/อุปกรณ์บารุงรักษา');
insert into FNM_EXPEND_GRP_OPREFER(FN_EXPGRP_CD, FN_EXPGRP_DES)values('3', 'ยา');
insert into FNM_EXPEND_GRP_OPREFER(FN_EXPGRP_CD, FN_EXPGRP_DES)values('6', 'บริการโลหิตและส่วนประกอบของโลหิต');
insert into FNM_EXPEND_GRP_OPREFER(FN_EXPGRP_CD, FN_EXPGRP_DES)values('7', 'ตรวจวินิจฉัยทางเทคนิคการแพยทย์และพยาธิวิทยา');
insert into FNM_EXPEND_GRP_OPREFER(FN_EXPGRP_CD, FN_EXPGRP_DES)values('8', 'ตรวจวินิจฉัยและรักษารังสีวิทยา');
insert into FNM_EXPEND_GRP_OPREFER(FN_EXPGRP_CD, FN_EXPGRP_DES)values('9', 'ตรวจวินิจฉัยโดยวิธีพิเศษ/การรักษากรณี High cost ที่กำหนด');
insert into FNM_EXPEND_GRP_OPREFER(FN_EXPGRP_CD, FN_EXPGRP_DES)values('A', 'ทำหัตการและเครื่องมือทางการแพทย์');
insert into FNM_EXPEND_GRP_OPREFER(FN_EXPGRP_CD, FN_EXPGRP_DES)values('B', 'อุปกรณ์และเครื่องมือบริการวิสัญญี');
insert into FNM_EXPEND_GRP_OPREFER(FN_EXPGRP_CD, FN_EXPGRP_DES)values('C', 'ค่าบริการทางการพยาบาล');
insert into FNM_EXPEND_GRP_OPREFER(FN_EXPGRP_CD, FN_EXPGRP_DES)values('D', 'บริการทางทันตกรรม');
insert into FNM_EXPEND_GRP_OPREFER(FN_EXPGRP_CD, FN_EXPGRP_DES)values('H', 'ค่าธรรมเนียม/ค่าบุคลากรทางการแพทย์');
insert into FNM_EXPEND_GRP_OPREFER(FN_EXPGRP_CD, FN_EXPGRP_DES)values('J', 'บำบัดรักษาอื่นๆ');
insert into FNM_EXPEND_GRP_OPREFER(FN_EXPGRP_CD, FN_EXPGRP_DES)values('5', 'เวชภัณฑ์(ที่ไม่ใช่ยา)');

select * from FNM_CODE



alter table FNM_CODE add fn_expopfer_cd varchar(20) default '';


create view CHA_OPREFER(pb_cmp_cd, fn_doc_type, fn_paid_amt, fn_disc_amt, fn_doc_date, fn_doc_no, fn_expopfer_cd)
as
select rd.pb_cmp_cd, rd.fn_doc_type, sum(rd.fn_paid_amt) as fn_paid_amt, sum(rd.fn_disc_amt) as fn_disc_amt, rd.fn_doc_date, rd.fn_doc_no, fc.fn_expopfer_cd
from fnt_recept_detail rd
left join fnm_code fc on (fc.fn_cd=rd.fn_cd)
--left join FNM_EXPEND_GRP_OPREFER fopref on (fopref.fn_expgrp_cd=fc.fn_expopfer_cd)
where --rd.fn_doc_no='2012061273' and rd.fn_doc_type='003' and pb_cmp_cd='1' and
fc.fn_expopfer_cd<>''
group by rd.pb_cmp_cd, rd.fn_doc_type, rd.fn_doc_date, rd.fn_doc_no, fc.fn_expopfer_cd

select rd.fn_cd, fc.fn_desthi, rd.fn_paid_amt, rd.fn_disc_amt, rd.fn_doc_date, rd.fn_doc_no, fc.fn_expopfer_cd
from fnt_recept_detail rd
left join fnm_code fc on (fc.fn_cd=rd.fn_cd)
left join FNM_EXPEND_GRP_OPREFER fopref on (fopref.fn_expgrp_cd=fc.fn_expopfer_cd)
where rd.fn_doc_no='2012061273' and rd.fn_doc_type='003' and pb_cmp_cd='1'

select * from CHA_OPREFER where pb_cmp_cd='1' and fn_doc_type='003' and fn_doc_no='2012062259'
where fn_paid_amt>0 order by fn_expopfer_cd

select * from PHM_DRUg

drop view DRUG_OPREFER

create view DRUG_OPREFER
    (   PB_CMP_CD,
        OP_VT_DATE,
        OP_VT_NO,
        OP_ASGN_DATE,
        OP_ASGN_NO,
        OP_HN_LOCAL,
        op_hn,
        PH_DRUG_OPPP,
        DRUG_CODE,
        FN_CD,
        FN_EXPOPFER_CD,
        QTY,
        PRICE,
        PH_UNIT_DES,
        DRUG_NAME,
        FN_PAY_CD
    ) as
select
a.PB_CMP_CD, a.OP_VT_DATE, a.OP_VT_NO, a.OP_ASGN_DATE ,a.OP_ASGN_NO,
f.OP_HN_LOCAL, a.op_hn, c.PH_DRUG_OPPP, b.PH_DRUG_CD as DRUG_CODE
, b.FN_CD, g.FN_EXPOPFER_CD,
 sum( case
        when b.PH_DOC_TYPE='PAYOPD'
        then b.PH_PAY_QNTY
        when b.PH_DOC_TYPE='RETOPD'
        then -b.PH_RET_QNTY
    end
    ) as QTY,
    avg(
    case
        when b.PH_DOC_TYPE='PAYOPD'
        then b.PH_PRI
        when b.PH_DOC_TYPE='RETOPD'
        then b.PH_PRI
    end
    ) as PRICE ,c.PH_UNIT_DES ,c.PH_SSOTRADNAME as DRUG_NAME, d.FN_PAY_CD
from pht_ohreq a
left join opt_assign d on a.PB_CMP_CD=d.PB_CMP_CD  and a.OP_VT_DATE=d.OP_VT_DATE  and a.OP_VT_NO=d.OP_VT_NO
    and a.OP_ASGN_DATE=d.OP_ASGN_DATE  and a.OP_ASGN_NO=d.OP_ASGN_NO
left join  pbm_cmp e on(a.PB_CMP_CD=e.pb_cmp_cd)
left join opm_pt_local f on(a.OP_HN=f.op_hn) ,
    pht_odreq b,
    PHM_DRUG c,FNM_CODE g
where a.PB_CMP_CD=b.PB_CMP_CD and a.PB_DEP_CD=b.PB_DEP_CD  and a.PH_DOC_TYPE=b.PH_DOC_TYPE  and a.PH_DOC_NO=b.PH_DOC_NO
    and b.PH_DRUG_CD=c.PH_DRUG_CD  and b.FN_CD=g.FN_CD and g.FN_EXPOPFER_CD='3'
    --and a.PB_CMP_CD ='1' and a.OP_ASGN_DATE= '2012-02-01' and a.OP_ASGN_NO=24
group by a.PB_CMP_CD, a.OP_VT_DATE, a.OP_VT_NO,
a.OP_ASGN_DATE,a.OP_ASGN_NO,f.OP_HN_LOCAL, a.op_hn,
c.PH_DRUG_OPPP,b.PH_DRUG_CD,b.FN_CD,c.PH_UNIT_DES,c.PH_SSOTRADNAME
,d.FN_PAY_CD,g.FN_EXPOPFER_CD
having sum( case
        when b.PH_DOC_TYPE='PAYOPD'
        then b.PH_PAY_QNTY
        when b.PH_DOC_TYPE='RETOPD'
        then -b.PH_RET_QNTY
    end)>0
    
    
select * from SEARCH_OPREFER where pb_cmp_cd='1' and op_vt_date='2012-04-01'

drop view search_oprefer;

/*create view search_oprefer
    (
        pb_cmp_cd,
        fn_doc_no,
        fn_doc_type,
        op_hn_oprefer,
        op_hn_local,
        op_hn,
        op_vt_date,
        op_vt_no,
        op_asgn_date,
        OP_asgn_no,
        ptname,
        doctor,
        fn_pay_des
    ) as
select
    a.pb_cmp_cd,
    a.fn_doc_no,
    a.fn_doc_type,
    substr(c.op_hn_local, 1, 4)||substr(c.op_hn_local, 6, 5) as op_hn_oprefer,
    c.op_hn_local,
    a.op_hn,
    a.op_vt_date,
    a.op_vt_no,
    a.op_asgn_date,
    a.OP_asgn_no,
    (b.pb_pfx_des||' '||b.op_name||' '||b.op_sname) AS ptname,
    GETUSER(a.pb_cmp_cd, e.dr_cd) as doctor,
    d.fn_pay_des --, sum(f.fn_paid_amt) as fn_paid_amt
from FNT_RECEPT_HEAD a
left join
    opm_pt b on(a.OP_HN=b.op_hn)
left join
    opm_pt_local c on(c.pb_cmp_cd=a.pb_cmp_cd
    and c.op_hn=b.op_hn)
left join
    fnm_pay d on(d.fn_pay_cd=a.FN_PAY_CD)-- and d.fn_pay_cd2='U')
left join
    opt_assign e on(e.pb_cmp_cd=a.pb_cmp_cd
    and e.op_hn=a.op_hn
    and e.op_vt_date=a.op_vt_date
    and e.op_vt_no=a.op_vt_no
    and a.OP_ASGN_DATE=e.op_asgn_date
    and a.OP_ASGN_NO=e.op_asgn_no) --left join fnt_recept_detail f on (f.pb_cmp_cd=a.pb_cmp_cd and f.fn_doc_type=a.fn_doc_type and f.fn_doc_no=f.fn_doc_no)
where --a.PB_CMP_CD='1' and a.OP_VT_DATE='2012-03-30' and
    a.fn_doc_type='003'
    and a.FN_PAY_STS<>'CANCEL'
    and d.fn_pay_cd2='U' --group by a.pb_cmp_cd, a.fn_doc_no, a.fn_doc_type, c.op_hn_local, a.op_hn, a.op_vt_date, a.op_vt_no, a.op_asgn_date, a.OP_asgn_no,
    --b.pb_pfx_des, b.op_name, b.op_sname, e.dr_cd
    --order by a.op_vt_date, a.op_vt_no, a.op_asgn_date, a.OP_asgn_no
*/

create view search_oprefer
    (
        pb_cmp_cd,
        fn_doc_no,
        fn_doc_type,
        op_hn_oprefer,
        op_hn_local,
        op_hn,
        op_vt_date,
        op_vt_no,
        op_asgn_date,
        OP_asgn_no,
        ptname,
        doctor,
        fn_pay_des
    ) as
select
    a.pb_cmp_cd,
    a.fn_doc_no,
    a.fn_doc_type,
    substr(c.op_hn_local, 1, 4)||substr(c.op_hn_local, 6, 5) as op_hn_oprefer,
    c.op_hn_local,
    a.op_hn,
    a.op_vt_date,
    a.op_vt_no,
    a.op_asgn_date,
    a.OP_asgn_no,
    (b.pb_pfx_des||' '||b.op_name||' '||b.op_sname) AS ptname,
    GETUSER(a.pb_cmp_cd, e.dr_cd) as doctor,
    d.fn_pay_des
    --f.pb_nsho_id--, sum(f.fn_paid_amt) as fn_paid_amt
from FNT_RECEPT_HEAD a
left join
    opm_pt b on(a.OP_HN=b.op_hn)
left join
    opm_pt_local c on(c.pb_cmp_cd=a.pb_cmp_cd
    and c.op_hn=b.op_hn)
left join
    fnm_pay d on(d.fn_pay_cd=a.FN_PAY_CD)-- and d.fn_pay_cd2='U')
left join
    pbm_cmp f on(f.pb_cmp_cd=d.pb_cmp_cd)
left join
    opt_assign e on(e.pb_cmp_cd=a.pb_cmp_cd
    and e.op_hn=a.op_hn
    and e.op_vt_date=a.op_vt_date
    and e.op_vt_no=a.op_vt_no
    and a.OP_ASGN_DATE=e.op_asgn_date
    and a.OP_ASGN_NO=e.op_asgn_no) --left join fnt_recept_detail f on (f.pb_cmp_cd=a.pb_cmp_cd and f.fn_doc_type=a.fn_doc_type and f.fn_doc_no=f.fn_doc_no)
where --a.PB_CMP_CD='1' and a.OP_VT_DATE='2012-03-30' and
    a.fn_doc_type='003'
    and a.FN_PAY_STS<>'CANCEL'
    and d.fn_pay_cd2='U' --group by a.pb_cmp_cd, a.fn_doc_no, a.fn_doc_type, c.op_hn_local, a.op_hn, a.op_vt_date, a.op_vt_no, a.op_asgn_date, a.OP_asgn_no,
    --b.pb_pfx_des, b.op_name, b.op_sname, e.dr_cd
    --order by a.op_vt_date, a.op_vt_no, a.op_asgn_date, a.OP_asgn_no


select * from fnm_pay

select * from pbm_cmp
pb_nsho_id

select * from opm_pt_local where xr_no like '2011%'

select * from ipt_visit where ip_cmp_cd='1' and ip_an='2011008797'

select * from fnt_recept_head where payout_doc_type<>''

select * from opm_pt_local where pb_cmp_cd='1' and op_hn='2012018598'

select * from bcar where name1 like '%ลูก%'

select * from fnm_pay

select * from v_oprefer_opd where pb_cmp_cd='1' and op_hn_local='2011025938'