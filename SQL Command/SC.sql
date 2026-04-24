drop table IPM_CARE_USER;

create table IPM_CARE_USER(
       ID bigint GENERATED ALWAYS AS IDENTITY(START WITH 1, INCREMENT BY 1, NO CACHE) primary key,
       pb_cmp_cd varchar(20) not null default '',
       ip_an varchar(20) not null default '',
       ip_care_user varchar(20) not null default '',
       ip_status varchar(20) not null default '',
       PB_USER_CREATE VARCHAR (20) not null default '',
       PB_USER_LAST VARCHAR (20) not null default '',
       PB_USER_NOW VARCHAR (20) not null default '',
       pb_now timestamp default current timestamp
)

create index IPM_CARE_USER_pk on IPM_CARE_USER(pb_cmp_cd, ip_an);

select * from IPM_CARE



select * from IPM_CARE_user

insert into IPM_CARE_user(pb_cmp_cd, ip_an, ip_care_user)values('1', '2013000079', '5930380');

insert into IPM_CARE_user(pb_cmp_cd, ip_an, ip_care_user)values('16', '2013000079', '5930380');

select * from syscat.functions where funcname='GETUSER'

select * from scm_user where pb_user='5930380'

select * from EMM_EMPLOYEE where em_cd='5930380'


create function GetUser(iem_cmp_cd varchar(20), iem_cd varchar(20))
returns varchar(255)
begin ATOMIC
      return (select em_name||'  '||em_sname from emm_employee where em_cmp_cd=iem_cmp_cd and em_cd=iem_cd);
end


select GetUser('1', 'E475004') from PBM_CMP where pb_cmp_cd='1'

select * from SCM_USER where pb_dft_cmp_cd='16'

select * from SCM_USER where pb_user='603171'

SELECT
    char(a.fn_doc_date, local) AS fn_doc_date,
    a.pb_cmp_cd,
    a.op_hn,
    l.op_hn_local,
    a.ip_an,
    a.fn_doc_no,
    char(d.ip_adm_date, local) AS ip_adm_date,
    d.ip_adm_time,
    a.fn_doc_type,
    x.fn_doc_des,
    (b.pb_pfx_des||' '||b.op_name||' '||b.op_sname) AS pt_name,
    (f.pb_pfx_des||' '||f.em_name||' '||f.em_sname) AS now_name,
    (h.firstname||' '||h.name1||'  '||h.code) AS ar,
    k.fn_pay_des,
    s.pb_cmp_des,
    (s.pb_cmp_addr1||' '||s.pb_cmp_addr2) AS pb_cmp_addr,
    '( ??????????????? )' AS CurStr,
    '??? ???????? ???????????' AS user_name,
    (g.pb_pfx_des||' '||g.em_name||' '||g.em_sname||' ['||d.ip_att_dr1||']') AS DR_DES,
    a.fn_pay_sts,
    (v.pb_pfx_des||' '||v.em_name||' '||v.em_sname) AS fn_user,
    h.billaddress,
    x.PB_DEP_DES,
    d.IP_ADM_TO_RM,
    char(d.ip_dischr_date, local) AS ip_dischr_date,
    d.ip_dischr_time,
    char(date(a.pb_now), local)||' '||char(time(a.pb_now), local) AS pb_now,
    (
    CASE
        WHEN (d.ip_dischr_date-d.ip_adm_date)=0
        THEN 1
        ELSE timestampdiff(16, char(d.ip_dischr_date-d.ip_adm_date))
    END
    ) AS hos_date,
    d.ip_misc_memo,
    b.op_id_no,
    h.taxno,
    GetUser(a.pb_cmp_cd, a.op_sale) AS sale,
    GetUser(a.pb_cmp_cd, w.ip_care_user) AS care_user
FROM fnt_recept_head a
LEFT JOIN
    opm_pt b ON(b.op_hn=a.op_hn)
LEFT JOIN
    opm_pt_local l ON(l.op_hn=a.op_hn
    AND l.pb_cmp_cd=a.pb_cmp_cd)
LEFT JOIN
    fnm_document_type x ON(x.fn_doc_type=a.fn_doc_type)
LEFT JOIN
    ipt_visit d ON(d.ip_cmp_cd=a.pb_cmp_cd
    AND d.op_hn=a.op_hn
    AND d.ip_an=a.ip_an)
LEFT JOIN
    emm_employee f ON(f.em_cmp_cd=a.pb_cmp_cd
    AND f.em_cd=a.pb_user_now)
LEFT JOIN
    bcar h ON(h.code=a.ar_cd)
LEFT JOIN
    fnm_pay k ON(k.fn_pay_cd=a.fn_pay_cd)
LEFT JOIN
    pbm_cmp s ON(s.pb_cmp_cd=a.pb_cmp_cd)
LEFT JOIN
    emm_employee g ON(g.em_cmp_cd=d.ip_cmp_cd
    AND g.em_cd=d.ip_att_dr1)
LEFT JOIN
    scm_user_detail u ON(u.pb_user=a.pb_user_now
    AND u.pb_cmp_cd=a.pb_cmp_cd)
LEFT JOIN
    emm_employee v ON(v.em_cmp_cd=u.pb_cmp_cd
    AND v.em_cd=u.em_cd)
LEFT JOIN
    pbm_depart x ON(x.PB_DEP_CD=d.IP_ADM_TO_WARD
    AND x.PB_DEP_CMP_CD=a.pb_cmp_cd)
LEFT JOIN
    IPM_CARE_USER w ON (w.pb_cmp_cd=a.pb_cmp_cd
    AND w.ip_an=a.ip_an)
WHERE a.ip_an<>''
    AND a.pb_cmp_cd='16'
    AND a.fn_doc_no='2013000828'
    AND a.fn_doc_type='001'
    AND a.fn_doc_type<>'004'
ORDER BY a.fn_doc_no

SELECT
    a.fn_doc_no,
    b.fn_cd_des,
    b.fn_desthi,
    (a.fn_paid_amt+a.fn_disc_amt) AS fn_paid_amt,
    a.fn_servchr_amt,
    a.fn_disc_amt,
    (a.fn_paid_amt) AS fn_total
FROM fnt_recept_detail a
LEFT JOIN
    fnm_code b ON (b.fn_cd=a.fn_cd)
WHERE a.pb_cmp_cd=:pb_cmp_cd
    AND a.fn_doc_no=:fn_doc_no
    AND a.fn_doc_type=:fn_doc_type
    AND a.fn_doc_date=:fn_doc_date
ORDER BY double(b.fn_cd)

select * from FNT_RECEPT_HEAD where pb_cmp_cd='16' and fn_doc_date between '2017-12-01' and '2017-12-31';

