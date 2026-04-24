drop view F19_DRUG;
drop view F19_DIAG;
drop view F19_OPA;
drop view F19_PERSON;
drop view F19_PROCED;
drop view F19_SERVICE;

select * from PHT_ODREQ

select * from PHT_OHREQ

create view F19_DRUG(PB_CMP_CD, OP_ASGN_DATE, DRUG_ID, PCUCODE, CID, SERVICE_ID,
DATE_SERV, DID, UNIT, UNIT_PACKING,  AMOUNT, DRUGPRIC, DRUGCOST, NOTEDATE, ACTIVE)
as
select a.PB_CMP_CD, g.OP_ASGN_DATE,
GENERATE_PERSON_ID(f.pb_nsho_id, g.OP_ASGN_NO, g.OP_ASGN_DATE)||'1' as DRUG_ID,  f.pb_nsho_id as PCUCODE,
c.op_id_no as CID,  GENERATE_PERSON_ID(f.pb_nsho_id, g.OP_ASGN_NO, g.OP_ASGN_DATE)||'1' as SERVICE_ID,
GENERATE_YMD(g.OP_ASGN_DATE) as DATE_SERV, h.ph_drug_oppp as DID,  a.PH_UNIT_DES as UNIT, '' as UNIT_PACKING,
a.PH_REQ_QNTY as AMOUNT, a.PH_PRI as DRUGPRIC, h.UNITCOST as DRUGCOST,
GENERATE_YMD(g.OP_ASGN_DATE) as NOTEDATE, '1' as ACTIVE
from PHT_ODREQ a
left join PHT_OHREQ g on(a.PB_CMP_CD=g.PB_CMP_CD and a.PH_DOC_TYPE=g.PH_DOC_TYPE and a.PH_DOC_NO=g.PH_DOC_NO)
left join phm_drug h on(a.PH_DRUG_CD=h.PH_DRUG_CD)
left join opt_assign b on(a.PB_CMP_CD=b.PB_CMP_CD and g.OP_HN=b.op_hn
and g.OP_VT_DATE=b.OP_VT_DATE and  g.OP_VT_NO=b.OP_VT_NO
and g.OP_ASGN_DATE=b.OP_ASGN_DATE
and g.OP_ASGN_NO=b.OP_ASGN_NO)
left join opm_pt c on(g.OP_HN=c.op_hn)
left join opm_pt_local e on(a.PB_CMP_CD=e.pb_cmp_cd and g.OP_HN=e.op_hn)
left join pbm_cmp f on(a.PB_CMP_CD=f.pb_cmp_cd)
where b.FN_PAY_CD in ('Í', 'Á', 'À', '¿', '¾', '»', 'º', '¹', '¸', '·', '¶', 'µ', '´', '³', '²%', '±', '°', '¯', '­', '«',
'ª', '©', '¨', '§', '¦', '¤', '¢', '¡¤', '¡¢', '¡¡', '¡', 'L', 'K', 'J', 'F', 'C', 'B', '18', '17', '16',
'15', '14', '12', '13', 'M', 'N')


select * from PHT_OHREQ

create view F19_DIAG
    (
        PB_CMP_CD,
        OP_ASGN_DATE,
        DIAG_ID,
        PCUCODE,
        CID,
        SERVICE_ID,
        DATE_SERV,
        DIAGTYPE,
        DIAGCODE,
        NOTEDATE,
        ACTIVE
    ) as
select
    a.PB_CMP_CD,
    a.OP_ASGN_DATE,
    GENERATE_PERSON_ID(f.pb_nsho_id, a.OP_ASGN_NO, a.OP_ASGN_DATE)||'1' as DIAG_ID,
    f.pb_nsho_id as PCUCODE,
    c.op_id_no as CID,
    GENERATE_PERSON_ID(f.pb_nsho_id, a.OP_ASGN_NO, a.OP_ASGN_DATE) as SERVICE_ID,
    GENERATE_YMD(a.OP_ASGN_DATE) as DATE_SERV,
    a.ICD10_TYPE as DIAGTYPE,
    ICD10_DIAG_CD as DIAGCODE,
    GENERATE_YMD(a.OP_ASGN_DATE) as NOTEDATE,
    '1' as ACTIVE
from pbt_opd_icd10d a
left join
    opt_assign b on(a.PB_CMP_CD=b.PB_CMP_CD
    and a.OP_HN=b.op_hn
    and a.OP_VT_DATE=b.OP_VT_DATE
    and a.OP_VT_NO=b.OP_VT_NO
    and a.OP_ASGN_DATE=b.OP_ASGN_DATE
    and a.OP_ASGN_NO=b.OP_ASGN_NO)
left join
    opm_pt c on(a.OP_HN=c.op_hn)
left join
    opm_pt_local e on(a.PB_CMP_CD=e.pb_cmp_cd
    and a.OP_HN=e.op_hn)
left join
    pbm_cmp f on(a.PB_CMP_CD=f.pb_cmp_cd)
where b.FN_PAY_CD in ('Í', 'Á', 'À', '¿', '¾', '»', 'º', '¹', '¸', '·', '¶', 'µ', '´', '³', '²%', '±', '°', '¯', '­', '«',
'ª', '©', '¨', '§', '¦', '¤', '¢', '¡¤', '¡¢', '¡¡', '¡', 'L', 'K', 'J', 'F', 'C', 'B', '18', '17', '16',
'15', '14', '12', '13', 'M', 'N')

create function OPA_DRUG_AMOUNT(ipb_cmp_cd varchar(20), iop_hn varchar(20), iop_vt_date date,
iop_vt_no int, iop_asgn_date date, iop_asgn_no int)
returns float
begin atomic
  return (select sum(b.ph_pay_qnty*b.ph_pri) from PHT_OHREQ a
    left join PHT_ODREQ b on(a.PB_CMP_CD=b.PB_CMP_CD and a.PH_DOC_TYPE=b.PH_DOC_TYPE and a.PH_DOC_NO=b.PH_DOC_NO)
    where a.pb_cmp_cd=ipb_cmp_cd and a.op_hn=iop_hn and a.op_vt_date=iop_vt_date and a.op_vt_no=iop_vt_no and
    a.op_asgn_date=iop_asgn_date and a.op_asgn_no = iop_asgn_no);
end

-- OLD
--create view F19_OPA
--    (
--        pb_cmp_cd,
--        op_asgn_date,
--        OPA_ID,
--        PCUCODE,
--        SERVICE_ID,
--        CID,
--        DATE_SERV,
--        CHRGITEM,
--        AMOUNT,
--        NOTEDATE
--    ) as
--select
--    a.pb_cmp_cd,
--    h.op_asgn_date,
--    GENERATE_PERSON_ID(f.pb_nsho_id, h.OP_ASGN_NO, h.OP_ASGN_DATE)||'1' as OPA_ID,
--    f.pb_nsho_id as PCUCODE,
--    GENERATE_PERSON_ID(f.pb_nsho_id, h.OP_ASGN_NO, h.OP_ASGN_DATE) as SERVICE_ID,
--    j.op_id_no as CID,
--    GENERATE_YMD(h.OP_ASGN_DATE) as DATE_SERV,
--    k.FN_EXPGRP5_CD as CHRGITEM,
--    sum(a.FN_PAID_AMT) as AMOUNT,
--    GENERATE_YMD(h.OP_ASGN_DATE) as NOTEDATE
--from fnt_recept_detail a
--left join
--    fnt_recept_head h on(h.pb_cmp_cd=a.pb_cmp_cd
--    and h.fn_doc_no=a.fn_doc_no
--    and h.fn_doc_type=a.fn_doc_type)
--left join
--    opm_pt_local c on(c.op_hn=h.op_hn
--    and c.pb_cmp_cd=h.pb_cmp_cd)
--left join
--    opt_assign e on (e.pb_cmp_cd=h.pb_cmp_cd
--    and e.op_hn=h.op_hn
--    and e.op_vt_no=h.op_vt_no
--    and e.op_vt_date=h.op_vt_date
--    and e.op_asgn_no=h.op_asgn_no
--    and e.op_asgn_date=h.op_asgn_date)
--left join
--    fnm_code k on(k.fn_cd=a.fn_cd)
--left join
--    opm_pt j on (h.op_hn=j.op_hn)
--left join
--    pbm_cmp f on(a.PB_CMP_CD=f.pb_cmp_cd)
--where h.ip_an=''
--    and h.fn_pay_sts=''
--    and h.FN_PAY_CD in ('Í', 'Á', 'À', '¿', '¾', '»', 'º', '¹', '¸', '·', '¶', 'µ', '´', '³', '²%', '±', '°', '¯', '­', '«', 'ª','©', '¨', '§', '¦', '¤', '¢', '¡¤', '¡¢', '¡¡', '¡', 'L', 'K', 'J', 'F', 'C', 'B', '18', '17', '16', '15', '14', '12', '13', 'M', 'N')
--group by a.pb_cmp_cd,
--    h.op_asgn_date,
--    f.pb_nsho_id,
--    h.OP_ASGN_NO,
--    h.OP_ASGN_DATE,
--    k.FN_EXPGRP5_CD,
--    j.op_id_no,
--    h.fn_pay_cd

drop view F19_OPA1

create view F19_OPA1
    (
        pb_cmp_cd,
        op_asgn_date,
        OPA_ID,
        PCUCODE,
        SERVICE_ID,
        CID,
        DATE_SERV,
        CHRGITEM,
        AMOUNT,
        NOTEDATE
    ) as
select
    a.pb_cmp_cd,
    h.op_asgn_date,
    GENERATE_PERSON_ID(f.pb_nsho_id, h.OP_ASGN_NO, h.OP_ASGN_DATE)||'1' as OPA_ID,
    f.pb_nsho_id as PCUCODE,
    GENERATE_PERSON_ID(f.pb_nsho_id, h.OP_ASGN_NO, h.OP_ASGN_DATE) as SERVICE_ID,
    j.op_id_no as CID,
    GENERATE_YMD(h.OP_ASGN_DATE) as DATE_SERV,
    k.FN_EXPGRP5_CD as CHRGITEM,
    (case when rtrim(ltrim(k.FN_EXPGRP5_CD))='9' then
      OPA_DRUG_AMOUNT(h.pb_cmp_cd, h.op_hn, h.op_vt_date, h.op_vt_no, h.op_asgn_date, h.op_asgn_no)
    else
      sum(a.FN_PAID_AMT)
    end) as AMOUNT,
    GENERATE_YMD(h.OP_ASGN_DATE) as NOTEDATE
from fnt_recept_detail a
left join
    fnt_recept_head h on(h.pb_cmp_cd=a.pb_cmp_cd
    and h.fn_doc_no=a.fn_doc_no
    and h.fn_doc_type=a.fn_doc_type)
left join
    opm_pt_local c on(c.op_hn=h.op_hn
    and c.pb_cmp_cd=h.pb_cmp_cd)
left join
    opt_assign e on (e.pb_cmp_cd=h.pb_cmp_cd
    and e.op_hn=h.op_hn
    and e.op_vt_no=h.op_vt_no
    and e.op_vt_date=h.op_vt_date
    and e.op_asgn_no=h.op_asgn_no
    and e.op_asgn_date=h.op_asgn_date)
left join
    fnm_code k on(k.fn_cd=a.fn_cd)
left join
    opm_pt j on (h.op_hn=j.op_hn)
left join
    pbm_cmp f on(a.PB_CMP_CD=f.pb_cmp_cd)
where h.ip_an=''
    and h.fn_pay_sts=''
    and h.FN_PAY_CD in ('Í', 'Á', 'À', '¿', '¾', '»', 'º', '¹', '¸', '·', '¶',
    'µ', '´', '³', '²%', '±', '°', '¯', '­', '«', 'ª','©', '¨', '§', '¦', '¤',
    '¢', '¡¤', '¡¢', '¡¡', '¡', 'L', 'K', 'J', 'F', 'C', 'B', '18', '17', '16',
    '15', '14', '12', '13', 'M', 'N')
group by a.pb_cmp_cd,
    h.pb_cmp_cd,
    h.op_asgn_date,
    f.pb_nsho_id,
    h.OP_ASGN_NO,
    h.OP_VT_DATE,
    k.FN_EXPGRP5_CD,
    j.op_id_no,
    h.fn_pay_cd,
    h.OP_VT_NO,
    h.op_hn

    
create view F19_PERSON
    (
        PB_CMP_CD,
        OP_ASGN_DATE,
        PERSON_ID,
        PCUCODE,
        CID,
        PID,
        HID,
        PRENAME,
        NAME,
        LNAME,
        HN,
        SEX,
        BIRTH,
        HOUSE,
        VILLAGE,
        TAMBON,
        AMPUR,
        CHANGWAT,
        MSTATUS,
        OCCUPA,
        RACE,
        NATION,
        RELIGION,
        EDUCATE,
        FSTATUS,
        FATHER,
        MOTHER,
        COUPLE,
        MOVEIN,
        DISCHAR,
        DDISCH,
        BGROUP,
        LABOR,
        TYPEAREA,
        UPDATE_DATE,
        NOTEDATE,
        ACTIVE
    ) as
select
    a.PB_CMP_CD,
    a.OP_VT_DATE,
    GENERATE_PERSON_ID(f.pb_nsho_id, a.OP_VT_NO, a.op_vt_date) as PERSON_ID,
    f.pb_nsho_id as PCUCODE,
    c.op_id_no as CID,
    GENERATE_PID(a.OP_VT_NO, a.op_vt_date) as PID,
    '' as HID,
    '' as PRENAME,
    '' as NAME,
    '' as LNAME,
    d.op_hn_local as HN,
    '' as SEX,
    '' as BIRTH,
    '' as HOUSE,
    '' as VILLAGE,
    '' as TAMBON,
    '' as AMPUR,
    '' as CHANGWAT,
    '' as MSTATUS,
    '' as OCCUPA,
    '' as RACE,
    '' as NATION,
    '' as RELIGION,
    '' as EDUCATE,
    '' as FSTATUS,
    '' as FATHER,
    '' as MOTHER,
    '' as COUPLE,
    '' as MOVEIN,
    '' as DISCHAR,
    '' as DDISCH,
    '' as BGROUP,
    '' as LABOR,
    '' as TYPEAREA,
    GENERATE_YMD(a.OP_VT_DATE) as UPDATE_DATE,
    GENERATE_YMD(a.OP_VT_DATE) as NOTEDATE,
    '1' as ACTIVE
from opt_visit a --left join opt_visit b on(a.PB_CMP_CD=b.pb_cmp_cd and a.OP_HN=b.op_hn and a.OP_VT_DATE=b.op_vt_date and a.OP_VT_NO=b.op_vt_no)
left join
    opm_pt c on(a.OP_HN=c.op_hn)
left join
    opm_pt_local d on(a.PB_CMP_CD=d.pb_cmp_cd
    and a.OP_HN=d.op_hn)
left join
    pbm_cmp f on(a.PB_CMP_CD=f.pb_cmp_cd)
    
    
create view F19_PROCED
    (
        PB_CMP_CD,
        OP_ASGN_DATE,
        PROCED_ID,
        PCUCODE,
        CID,
        SERVICE_ID,
        DATE_SERV,
        PROCED,
        SERVPRIC,
        NOTEDATE
    ) as
select
    a.PB_CMP_CD,
    a.OP_ASGN_DATE,
    GENERATE_PERSON_ID(f.pb_nsho_id, a.OP_ASGN_NO, a.OP_ASGN_DATE)||'1' as PROCED_ID,
    f.pb_nsho_id as PCUCODE,
    c.op_id_no as CID,
    GENERATE_PERSON_ID(f.pb_nsho_id, a.OP_ASGN_NO, a.OP_ASGN_DATE) as SERVICE_ID,
    GENERATE_YMD(a.OP_ASGN_DATE) as DATE_SERV,
    a.icd9_diag_cd as PROCED,
    0.0 as SERVPRIC,
    GENERATE_YMD(a.OP_ASGN_DATE) as NOTEDATE
from PBT_OPD_ICD9 a
left join
    opt_assign b on(a.PB_CMP_CD=b.PB_CMP_CD
    and a.OP_HN=b.op_hn
    and a.OP_VT_DATE=b.OP_VT_DATE
    and a.OP_VT_NO=b.OP_VT_NO
    and a.OP_ASGN_DATE=b.OP_ASGN_DATE
    and a.OP_ASGN_NO=b.OP_ASGN_NO)
left join
    opm_pt c on(a.OP_HN=c.op_hn)
left join
    opm_pt_local e on(a.PB_CMP_CD=e.pb_cmp_cd
    and a.OP_HN=e.op_hn)
left join
    pbm_cmp f on(a.PB_CMP_CD=f.pb_cmp_cd)
where b.FN_PAY_CD in ('Í', 'Á', 'À', '¿', '¾', '»', 'º', '¹', '¸', '·', '¶', 'µ', '´', '³', '²%', '±', '°', '¯', '­', '«',
'ª', '©', '¨', '§', '¦', '¤', '¢', '¡¤', '¡¢', '¡¡', '¡', 'L', 'K', 'J', 'F', 'C', 'B', '18', '17', '16',
'15', '14', '12', '13', 'M', 'N')


drop view F19_SERVICE1;

create view F19_SERVICE1
    (
        PB_CMP_CD,
        OP_ASGN_DATE,
        SERVICE_ID,
        PCUCODE,
        HN,
        CID,
        DATE_SERV,
        TIME_SERVICE,
        LOCATE,
        PTTYPE,
        INTIME,
        PRICE,
        INSTYPE,
        INSID,
        MAIN,
        PAY,
        REFERIN,
        REFINHOS,
        REFEROUT,
        REFOUHOS,
        NOTEDATE,
        ACTIVE
    ) as
select
    a.PB_CMP_CD,
    a.OP_ASGN_DATE,
    GENERATE_PERSON_ID(f.pb_nsho_id, a.OP_ASGN_NO, a.OP_ASGN_DATE) as SERVICE_ID,
    f.pb_nsho_id as PCUCODE,
    e.op_hn_local as HN,
    c.op_id_no as CID,
    GENERATE_YMD(a.OP_ASGN_DATE) as DATE_SERV,
    GENERATE_TIME(b.OP_ASGN_TIME) as TIME_SERVICE,
    '' as LOCATE,
    '' as PTTYPE,
    '1' as INTIME,
    --GENERATE_PRICE(a.PB_CMP_CD, a.FN_DOC_NO, a.FN_DOC_TYPE) as PRICE,
    generate_pay_drug(a.pb_cmp_cd, a.op_hn, a.op_vt_date, a.op_vt_no, a.op_asgn_date, a.op_asgn_no) as PRICE,
    '' as INSTYPE,
    '' as INSID,
    f.pb_nsho_id as MAIN,
    --GENERATE_PAY(a.PB_CMP_CD, a.FN_DOC_NO, a.FN_DOC_TYPE) as PAY,
    generate_pay_drug(a.pb_cmp_cd, a.op_hn, a.op_vt_date, a.op_vt_no, a.op_asgn_date, a.op_asgn_no) as PAY,
    '0' as REFERIN,
    '' as REFINHOS,
    '' as REFEROUT,
    '' as REFOUHOS,
    GENERATE_YMD(a.OP_ASGN_DATE) as NOTEDATE,
    '1' as ACTIVE
from fnt_recept_head a
left join
    opt_assign b on(a.PB_CMP_CD=b.PB_CMP_CD
    and a.OP_HN=b.op_hn
    and a.OP_VT_DATE=b.OP_VT_DATE
    and a.OP_VT_NO=b.OP_VT_NO
    and a.OP_ASGN_DATE=b.OP_ASGN_DATE
    and a.OP_ASGN_NO=b.OP_ASGN_NO)
left join
    opm_pt c on(a.OP_HN=c.op_hn)
left join
    opm_pt_local e on(a.PB_CMP_CD=e.pb_cmp_cd
    and a.OP_HN=e.op_hn)
left join
    pbm_cmp f on(a.PB_CMP_CD=f.pb_cmp_cd)
where a.FN_PAY_STS=''
    and
    (
        a.FN_DOC_TYPE in ('001', '002','003')
    )
and a.FN_PAY_CD in ('Í', 'Á', 'À', '¿', '¾', '»', 'º', '¹', '¸', '·', '¶', 'µ', '´', '³', '²%', '±', '°', '¯', '­', '«',
'ª', '©', '¨', '§', '¦', '¤', '¢', '¡¤', '¡¢', '¡¡', '¡', 'L', 'K', 'J', 'F', 'C', 'B', '18', '17', '16',
'15', '14', '12', '13', 'M', 'N')






create view fin_op_search
    (
        pb_cmp_cd,
        fn_pay,
        fn_paid,
        fn_disc_amt,
        op_asgn_date,
        op_hn,
        op_hn_local,
        ptname,
        op_name,
        op_sname,
        dr_cd,
        op_vt_date,
        op_vt_no,
        op_asgn_no,
        op_asgn_sts,
        op_asgn_sts_pb_rec_des,
        ph_sts_pb_rec_des,
        fn_pay_des,
        dr_name,
        op_ph_date,
        ph_sts,
        lb_sts,
        xr_sts,
        df_sts,
        ad_sts,
        phy_sts,
        kny_sts,
        den_sts,
        othr_sts,
        or_sts,
        fn_pay_cd,
        op_vt_sts,
        op_vt_sts_des,
        op_vt_fn_sts,
        op_asgn_fn_sts,
        ip_an,
        op_memo
    ) as
select
    a.pb_cmp_cd,
    round
    (
        (
        select
            (
            case
                when (sum(fn_amt-fn_disc_amt+fn_servchr_amt) is null)
                then 0.00
                else sum(fn_amt-fn_disc_amt+fn_servchr_amt)
            end
            )
        from fnt_op_keep
        where pb_cmp_cd=a.pb_cmp_cd
            and op_vt_no=a.op_vt_no
            and op_vt_date=a.op_vt_date
            and op_asgn_no=a.op_asgn_no
            and op_asgn_date=a.op_asgn_date
            and fn_paid_sts<>'CANCEL'
        )
        , 0
    )as fn_pay,
    round
    (
        (
        select
            (
            case
                when (sum(fn_pay+fn_disc_amt) is null)
                then 0.00
                else sum(fn_pay+fn_disc_amt)
            end
            )
        from fnt_recept_detail_opd
        where pb_cmp_cd=a.pb_cmp_cd
            and op_vt_no=a.op_vt_no
            and op_vt_date=a.op_vt_date
            and op_asgn_no=a.op_asgn_no
            and op_asgn_date=a.op_asgn_date
            and fn_sts<>'CANCEL'
        )
        , 0
    ) as fn_paid,
    round
    (
        (
        select
            (
            case
                when (sum(fn_disc_amt) is null)
                then 0.00
                else sum(fn_disc_amt)
            end
            )
        from fnt_recept_detail_opd
        where pb_cmp_cd=a.pb_cmp_cd
            and op_vt_no=a.op_vt_no
            and op_vt_date=a.op_vt_date
            and op_asgn_no=a.op_asgn_no
            and op_asgn_date=a.op_asgn_date
            and fn_sts<>'CANCEL'
        )
        , 0
    ) as fn_disc_amt,
    a.op_asgn_date,
    a.op_hn,
    f.op_hn_local,
    (c.pb_pfx_des||' '||c.op_name||'  '||c.op_sname) as ptname,
    c.op_name,
    c.op_sname,
    a.dr_cd,
    a.op_vt_date,
    b.op_vt_no,
    a.op_asgn_no,
    a.op_asgn_sts,
    j.pb_rec_des as op_asgn_sts_pb_rec_des,
    j.pb_rec_des as ph_sts_pb_rec_des,
    e.fn_pay_des,
    (h.pb_pfx_des||' '||h.em_name||'  '||h.em_sname) as dr_name,
    a.op_ph_date,
    a.ph_sts,
    a.lb_sts,
    a.xr_sts,
    a.df_sts,
    a.ad_sts,
    a.phy_sts,
    a.kny_sts,
    a.den_sts,
    a.othr_sts,
    a.or_sts,
    a.fn_pay_cd,
    b.op_vt_sts,
    k.pb_rec_des as op_vt_sts_des,
    b.op_vt_fn_sts,
    a.op_asgn_fn_sts,
    g.ip_an,
    f.op_memo
from opt_assign a
left join
    opt_visit b on (a.PB_CMP_CD=b.PB_CMP_CD
    and a.OP_VT_NO=b.OP_VT_NO
    and a.OP_VT_DATE=b.OP_VT_DATE)
left join
    ipt_visit g on(g.ip_cmp_cd=a.pb_cmp_cd
    and g.op_hn=a.op_hn
    and g.op_vt_no=a.op_vt_no
    and g.op_vt_date=a.op_vt_date)
left join
    opm_pt_local f on (f.pb_cmp_cd=a.pb_cmp_cd
    and f.op_hn=a.op_hn)
left join
    opm_pt c on(a.PB_CMP_CD=b.PB_CMP_CD
    and a.op_hn=c.op_hn) --left join pbm_pfx d on(c.pb_pfx_des=d.pb_pfx_des)
left join
    fnm_pay e on(e.fn_pay_cd=a.fn_pay_cd)
left join
    emm_employee h on(h.em_cmp_cd=a.pb_cmp_cd
    and h.em_cd=a.dr_cd
    and h.em_type='D')
left join
    pbm_record_status j on(j.pb_rec_cd=a.op_asgn_sts)
left join
    pbm_record_status i on(i.pb_rec_cd=a.ph_sts)
left join
    pbm_record_status k on(k.pb_rec_cd=b.op_vt_sts)
    

drop procedure LOGIN_KNT;

CREATE PROCEDURE DB2ADMIN.LOGIN_KNT(
IN CMP_CD VARCHAR(20), IN USER_NAME VARCHAR(20), IN USER_PASSWD VARCHAR(20),
OUT PB_CMP_CD VARCHAR(20), OUT EM_CD VARCHAR(20), OUT EM_CMP_CD VARCHAR(20),
OUT DFT_CMP_CD VARCHAR(20), OUT DFT_DEP_CD VARCHAR(20), OUT DFT_DEP_DES VARCHAR(50), OUT PB_USER_TYPE VARCHAR(20),
OUT USER_DES VARCHAR(50), OUT USER_DES_E VARCHAR(50), OUT PB_CMP_DES_ENG VARCHAR(50),
OUT PB_REG_STS VARCHAR(20), OUT PB_FINOPD_STS VARCHAR(20), OUT PB_FINIPD_STS VARCHAR(20),
OUT PB_ICD109_STS VARCHAR(20))
BEGIN ATOMIC
  DECLARE FPB_CMP_CD VARCHAR(20) DEFAULT '';
  DECLARE FEM_CD VARCHAR(20) DEFAULT '';
  DECLARE FEM_CMP_CD VARCHAR(20) DEFAULT '';
  DECLARE FDFT_CMP_CD VARCHAR(20) DEFAULT '';
  DECLARE FDFT_DEP_CD VARCHAR(20) DEFAULT '';
  DECLARE FDFT_DEP_DES VARCHAR(50) DEFAULT '';
  DECLARE FPB_USER_TYPE VARCHAR(20) DEFAULT '';
  DECLARE FUSER_DES VARCHAR(50) DEFAULT '';
  DECLARE FUSER_DES_E VARCHAR(50) DEFAULT '';
  DECLARE FPB_CMP_DES_ENG VARCHAR(50) DEFAULT '';
  DECLARE FPB_REG_STS VARCHAR(20) DEFAULT '';
  DECLARE FPB_FINOPD_STS VARCHAR(20) DEFAULT '';
  DECLARE FPB_FINIPD_STS VARCHAR(20) DEFAULT '';
  DECLARE FPB_ICD109_STS VARCHAR(20) DEFAULT '';
  SELECT B.PB_CMP_CD, B.EM_CD, B.EM_CMP_CD,
  B.DFT_CMP_CD, B.DFT_DEP_CD, E.PB_DEP_DES, A.PB_USER_TYPE,
  (C.PB_PFX_DES||' '||C.EM_NAME||' '||C.EM_SNAME) AS USER_DES,
  (C.EM_PFX_DES_ENG||' '||C.EM_NAME_ENG||' '||C.EM_SNAME_ENG) AS USER_DES_E,
  D.PB_CMP_DES_ENG,
  B.PB_REG_STS, B.PB_FINOPD_STS, B.PB_FINIPD_STS,
  B.PB_ICD109_STS
  INTO FPB_CMP_CD, FEM_CD, FEM_CMP_CD,
    FDFT_CMP_CD, FDFT_DEP_CD, FDFT_DEP_DES, FPB_USER_TYPE,
	FUSER_DES, FUSER_DES_E, FPB_CMP_DES_ENG,
	FPB_REG_STS, FPB_FINOPD_STS, FPB_FINIPD_STS,
	FPB_ICD109_STS
  FROM SCM_USER A
  INNER JOIN SCM_USER_DETAIL B ON (A.PB_USER=B.PB_USER)
  INNER JOIN EMM_EMPLOYEE C ON (C.EM_CMP_CD=B.EM_CMP_CD AND C.EM_CD=B.EM_CD)
  INNER JOIN PBM_CMP D ON (D.PB_CMP_CD=B.PB_CMP_CD)
  INNER JOIN PBM_DEPART E ON (E.PB_DEP_CD=B.DFT_DEP_CD AND E.PB_DEP_CMP_CD=B.PB_CMP_CD)
  WHERE B.PB_CMP_CD = CMP_CD
  AND A.PB_USER = USER_NAME
  AND A.PB_USER_PWD = USER_PASSWD
  AND A.PB_USER_TYPE <> 'USERTYPE2';

  IF FPB_CMP_CD<>'' THEN
	if FPB_CMP_CD is null then
      SET PB_CMP_CD = '';
    else
      SET PB_CMP_CD = FPB_CMP_CD;
    end if ;

    if FEM_CD is null then
      SET EM_CD = '';
	else
      SET EM_CD = FEM_CD;
    end if;

    if FEM_CMP_CD is null then
       SET EM_CMP_CD = '';
    else
       SET EM_CMP_CD = FEM_CMP_CD;
    end if;

	if  FDFT_CMP_CD is null then
	  SET DFT_CMP_CD = '';
	else
      SET DFT_CMP_CD = FDFT_CMP_CD;
    end if;

    if FDFT_DEP_CD is null then
      SET DFT_DEP_CD = '';
	else
      SET DFT_DEP_CD = FDFT_DEP_CD;
    end if;

    if  FDFT_DEP_DES is null then
      SET DFT_DEP_DES = '';
    else
      SET DFT_DEP_DES = FDFT_DEP_DES;
    end if;

    if FPB_USER_TYPE is null then
      SET PB_USER_TYPE = '';
    else
      SET PB_USER_TYPE = FPB_USER_TYPE;
    end if;

    if  FUSER_DES is null then
      SET USER_DES = '';
    else
      SET USER_DES = FUSER_DES;
    end if;

    if FUSER_DES_E is null then
      SET USER_DES_E = '';
    else
      SET USER_DES_E = FUSER_DES_E;
    end if;

    if FPB_CMP_DES_ENG is null then
      SET PB_CMP_DES_ENG = '';
    else
      SET PB_CMP_DES_ENG = FPB_CMP_DES_ENG;
    end if;

    if  FPB_REG_STS is null then
      SET PB_REG_STS = '';
    else
      SET PB_REG_STS = FPB_REG_STS;
    end if;

    if FPB_FINOPD_STS is null then
      SET PB_FINOPD_STS = '';
    else
      SET PB_FINOPD_STS = FPB_FINOPD_STS;
    end if;

    if FPB_FINIPD_STS is null then
      SET PB_FINIPD_STS = '';
    else
      SET PB_FINIPD_STS = FPB_FINIPD_STS;
    end if;

    if FPB_ICD109_STS is null then
      SET PB_ICD109_STS = '';
    else
      SET PB_ICD109_STS = FPB_ICD109_STS;
    end if;
  ELSE
    SET PB_CMP_CD = '';
    SET EM_CD = '';
    SET EM_CMP_CD = '';
    SET DFT_CMP_CD = '';
    SET DFT_DEP_CD = '';
    SET DFT_DEP_DES = '';
    SET PB_USER_TYPE = '';
    SET USER_DES = '';
    SET USER_DES_E = '';
    SET PB_CMP_DES_ENG = '';
    SET PB_REG_STS = '';
    SET PB_FINOPD_STS = '';
    SET PB_FINIPD_STS = '';
    SET PB_ICD109_STS = '';
  END IF;
END


select * from v_check_finance where pb_cmp_cd='1' and
OP_ASGN_DATE between '2011-11-16 00:00:00' and '2011-11-16 00:00:00' and
fn_doc_type='001' order by ar_cd, op_asgn_date, fn_doc_type, fn_doc_no

select * from F19_OPA1 Where pb_cmp_cd='1' and op_asgn_date='2011-10-1'

create function db2admin.generate_pay(pb_cmp_cd_ varchar(20), fn_doc_no_ varchar(20), fn_doc_type_ varchar(20))
returns decimal(8,2)
begin atomic
  declare ext decimal(8,2);
  set ext = (select sum(fn_paid_amt) from fnt_recept_detail where pb_cmp_cd=pb_cmp_cd_ and fn_doc_no=fn_doc_no_ and fn_doc_type=fn_doc_type_);
  return ext;
end

drop function db2admin.generate_pay_drug

create function db2admin.generate_pay_drug(pb_cmp_cd_ varchar(20), op_hn_ varchar(20), op_vt_date_ date, op_vt_no_ int, op_asgn_date_ date, op_asgn_no_ int)
returns decimal(8,2)
begin atomic
  declare ext decimal(8,2);
  set ext = (select sum(fn_amt) from fnt_op_keep where pb_cmp_cd=pb_cmp_cd_
    and op_hn=op_hn_ and op_vt_date=op_vt_date_ and op_vt_no=op_vt_no_
    and op_asgn_date=op_asgn_date_ and op_asgn_no=op_asgn_no_);
  return ext;
end

create function db2admin.generate_price(pb_cmp_cd_ varchar(20), fn_doc_no_ varchar(20), fn_doc_type_ varchar(20))
returns decimal(8,2)
begin atomic
  declare ext decimal(8,2);
  set ext = (select sum(fn_paid_amt+fn_disc_amt) from fnt_recept_detail where pb_cmp_cd=pb_cmp_cd_ and fn_doc_no=fn_doc_no_ and fn_doc_type=fn_doc_type_);
  return ext;
end


select * from fnt_recept_head where pb_cmp_cd='50' and fn_doc_type='002' and fn_doc_date='2011-10-10'


create view F19_DRUG
    (
        PB_CMP_CD,
        OP_ASGN_DATE,
        DRUG_ID,
        PCUCODE,
        CID,
        SERVICE_ID,
        DATE_SERV,
        DID,
        UNIT,
        UNIT_PACKING,
        AMOUNT,
        DRUGPRIC,
        DRUGCOST,
        NOTEDATE,
        ACTIVE
    ) as
select
    a.PB_CMP_CD,
    g.OP_ASGN_DATE,
    GENERATE_PERSON_ID(f.pb_nsho_id, g.OP_ASGN_NO, g.OP_ASGN_DATE)||'1' as DRUG_ID,
    f.pb_nsho_id as PCUCODE,
    c.op_id_no as CID,
    GENERATE_PERSON_ID(f.pb_nsho_id, g.OP_ASGN_NO, g.OP_ASGN_DATE) as SERVICE_ID,
    GENERATE_YMD(g.OP_ASGN_DATE) as DATE_SERV,
    h.ph_drug_oppp as DID,
    a.PH_UNIT_DES as UNIT,
    '' as UNIT_PACKING,
    a.PH_REQ_QNTY as AMOUNT,
    a.PH_PRI*a.PH_REQ_QNTY as DRUGPRIC,
    h.UNITCOST as DRUGCOST,
    GENERATE_YMD(g.OP_ASGN_DATE) as NOTEDATE,
    '1' as ACTIVE
from PHT_ODREQ a
left join
    PHT_OHREQ g on(a.PB_CMP_CD=g.PB_CMP_CD
    and a.PH_DOC_TYPE=g.PH_DOC_TYPE
    and a.PH_DOC_NO=g.PH_DOC_NO)
left join
    phm_drug h on(a.PH_DRUG_CD=h.PH_DRUG_CD)
left join
    opt_assign b on(a.PB_CMP_CD=b.PB_CMP_CD
    and g.OP_HN=b.op_hn
    and g.OP_VT_DATE=b.OP_VT_DATE
    and g.OP_VT_NO=b.OP_VT_NO
    and g.OP_ASGN_DATE=b.OP_ASGN_DATE
    and g.OP_ASGN_NO=b.OP_ASGN_NO)
left join
    opm_pt c on(g.OP_HN=c.op_hn)
left join
    opm_pt_local e on(a.PB_CMP_CD=e.pb_cmp_cd
    and g.OP_HN=e.op_hn)
left join
    pbm_cmp f on(a.PB_CMP_CD=f.pb_cmp_cd)
where b.FN_PAY_CD in
('Í', 'Á', 'À', '¿', '¾', '»', 'º', '¹', '¸',
'·', '¶', 'µ', '´', '³', '²%', '±', '°', '¯',
'­', '«', 'ª', '©', '¨', '§', '¦', '¤', '¢',
'¡¤', '¡¢', '¡¡', '¡', 'L', 'K', 'J', 'F',
'C', 'B', '18', '17', '16', '15', '14',
'12', '13', 'M', 'N')


select * from PHT_OHREQ a where pb_cmp_cd='10' and op_hn='2008245392' and op_vt_no=38 and op_vt_date='2011-12-01'

select * from PHT_ODREQ a where pb_cmp_cd='10' and op_hn='2008245392' and op_vt_no=38 and op_vt_date='2011-12-01'

select * from fnt_op_keep where pb_cmp_cd='10' and op_hn='2008245392' and op_vt_no=38 and op_vt_date='2011-12-01'


select  * from PHT_ODREQ where pb_cmp_cd='10' and ph_doc_type='PAYOPD' and ph_doc_no='1054/025119';

select  * from PHT_OHREQ where pb_cmp_cd='10' and ph_doc_type='RETOPD' and ph_doc_no='1054/000696';

select  ph_pri*ph_pay_qnty from PHT_ODREQ where pb_cmp_cd='10' and ph_doc_type='PAYOPD' and ph_doc_no='1054/025119';
select  ph_pri*ph_pay_qnty from PHT_ODREQ where pb_cmp_cd='10' and ph_doc_type='PAYOPD' and ph_doc_no='1054/025120';
select  ph_pri*ph_ret_qnty from PHT_ODREQ where pb_cmp_cd='10' and ph_doc_type='RETOPD' and ph_doc_no='1054/000696';

select case when a.ph_doc_type='PAYOPD'
                 then sum(a.ph_pri*a.ph_pay_qnty)
            when a.ph_doc_type='RETOPD'
                 then -sum(a.ph_pri*a.ph_ret_qnty) end
from PHT_ODREQ a
left join PHT_OHREQ b on(a.PB_CMP_CD=b.pb_cmp_cd and a.PH_DOC_TYPE=b.ph_doc_type and a.PH_DOC_NO=b.PH_DOC_NO)
where
b.pb_cmp_cd='10' and
b.op_hn='2008245392' and
b.op_vt_date='2011-12-01' and
b.op_vt_no=38 and
b.op_asgn_date='2011-12-01' and
b.op_asgn_no=38
group by a.ph_doc_type


select --a.PB_CMP_CD, g.OP_ASGN_DATE,
--GENERATE_PERSON_ID(f.pb_nsho_id, g.OP_ASGN_NO, g.OP_ASGN_DATE)||'1' as DRUG_ID,  f.pb_nsho_id as PCUCODE,
--c.op_id_no as CID,  GENERATE_PERSON_ID(f.pb_nsho_id, g.OP_ASGN_NO, g.OP_ASGN_DATE)||'1' as SERVICE_ID,
--GENERATE_YMD(g.OP_ASGN_DATE) as DATE_SERV, h.ph_drug_oppp as DID,  a.PH_UNIT_DES as UNIT, '' as UNIT_PACKING,
--a.PH_REQ_QNTY as AMOUNT, a.PH_PRI as DRUGPRIC, h.UNITCOST as DRUGCOST,
--GENERATE_YMD(g.OP_ASGN_DATE) as NOTEDATE, '1' as ACTIVE
case when a.ph_doc_type='PAYOPD'
                 then sum(a.ph_pri*a.ph_pay_qnty)
            when a.ph_doc_type='RETOPD'
                 then -sum(a.ph_pri*a.ph_ret_qnty) end
from PHT_ODREQ a
left join PHT_OHREQ g on(a.PB_CMP_CD=g.PB_CMP_CD and a.PH_DOC_TYPE=g.PH_DOC_TYPE and a.PH_DOC_NO=g.PH_DOC_NO)
left join phm_drug h on(a.PH_DRUG_CD=h.PH_DRUG_CD)
left join opt_assign b on(a.PB_CMP_CD=b.PB_CMP_CD and g.OP_HN=b.op_hn
and g.OP_VT_DATE=b.OP_VT_DATE and  g.OP_VT_NO=b.OP_VT_NO
and g.OP_ASGN_DATE=b.OP_ASGN_DATE
and g.OP_ASGN_NO=b.OP_ASGN_NO)
left join opm_pt c on(g.OP_HN=c.op_hn)
left join opm_pt_local e on(a.PB_CMP_CD=e.pb_cmp_cd and g.OP_HN=e.op_hn)
left join pbm_cmp f on(a.PB_CMP_CD=f.pb_cmp_cd)
where b.FN_PAY_CD in ('Í', 'Á', 'À', '¿', '¾', '»', 'º', '¹', '¸', '·', '¶', 'µ', '´', '³', '²%', '±', '°', '¯', '­', '«',
'ª', '©', '¨', '§', '¦', '¤', '¢', '¡¤', '¡¢', '¡¡', '¡', 'L', 'K', 'J', 'F', 'C', 'B', '18', '17', '16',
'15', '14', '12', '13', 'M', 'N') and
g.pb_cmp_cd='10' and
g.op_hn='2008245392' and
g.op_vt_date='2011-12-01' and
g.op_vt_no=38 and
g.op_asgn_date='2011-12-01' and
g.op_asgn_no=38
group by a.ph_doc_type


--à¡èÒ
create view F19_DRUG
    (
        PB_CMP_CD,
        OP_ASGN_DATE,
        DRUG_ID,
        PCUCODE,
        CID,
        SERVICE_ID,
        DATE_SERV,
        DID,
        UNIT,
        UNIT_PACKING,
        AMOUNT,
        DRUGPRIC,
        DRUGCOST,
        NOTEDATE,
        ACTIVE
    ) as
select
    a.PB_CMP_CD,
    g.OP_ASGN_DATE,
    GENERATE_PERSON_ID(f.pb_nsho_id, g.OP_ASGN_NO, g.OP_ASGN_DATE)||'1' as DRUG_ID,
    f.pb_nsho_id as PCUCODE,
    c.op_id_no as CID,
    GENERATE_PERSON_ID(f.pb_nsho_id, g.OP_ASGN_NO, g.OP_ASGN_DATE) as SERVICE_ID,
    GENERATE_YMD(g.OP_ASGN_DATE) as DATE_SERV,
    h.ph_drug_oppp as DID,
    a.PH_UNIT_DES as UNIT,
    '' as UNIT_PACKING,
    a.PH_REQ_QNTY as AMOUNT,
    a.PH_PRI*a.PH_REQ_QNTY as DRUGPRIC,
    h.UNITCOST as DRUGCOST,
    GENERATE_YMD(g.OP_ASGN_DATE) as NOTEDATE,
    '1' as ACTIVE
from PHT_ODREQ a
left join
    PHT_OHREQ g on(a.PB_CMP_CD=g.PB_CMP_CD
    and a.PH_DOC_TYPE=g.PH_DOC_TYPE
    and a.PH_DOC_NO=g.PH_DOC_NO)
left join
    phm_drug h on(a.PH_DRUG_CD=h.PH_DRUG_CD)
left join
    opt_assign b on(a.PB_CMP_CD=b.PB_CMP_CD
    and g.OP_HN=b.op_hn
    and g.OP_VT_DATE=b.OP_VT_DATE
    and g.OP_VT_NO=b.OP_VT_NO
    and g.OP_ASGN_DATE=b.OP_ASGN_DATE
    and g.OP_ASGN_NO=b.OP_ASGN_NO)
left join
    opm_pt c on(g.OP_HN=c.op_hn)
left join
    opm_pt_local e on(a.PB_CMP_CD=e.pb_cmp_cd
    and g.OP_HN=e.op_hn)
left join
    pbm_cmp f on(a.PB_CMP_CD=f.pb_cmp_cd)
where b.FN_PAY_CD in
('Í', 'Á', 'À', '¿', '¾', '»', 'º', '¹', '¸', '·', '¶', 'µ', '´', '³', '²%', '±', '°', '¯', '­', '«', 'ª', '©', '¨', '§', '¦', '¤', '¢', '¡¤', '¡¢', '¡¡', '¡', 'L', 'K', 'J', 'F', 'C', 'B', '18', '17', '16', '15', '14', '12', '13', 'M', 'N')


--ãËÁè ¾ÕèµÙèàÊÃçÁãËé
create view F19_DRUG
    (
        PB_CMP_CD,
        OP_ASGN_DATE,
        DRUG_ID,
        PCUCODE,
        CID,
        SERVICE_ID,
        DATE_SERV,
        DID,
        UNIT,
        UNIT_PACKING,
        AMOUNT,
        DRUGPRIC,
        DRUGCOST,
        NOTEDATE,
        ACTIVE
    ) as
select
    a.PB_CMP_CD ,
    a.OP_ASGN_DATE ,
    GENERATE_PERSON_ID(e.pb_nsho_id,a.OP_ASGN_NO,a.OP_ASGN_DATE)||'1' as DRUG_ID ,
    e.pb_nsho_id as PCUCODE ,
    f.op_id_no as CID ,
    GENERATE_PERSON_ID(e.pb_nsho_id,a.OP_ASGN_NO,a.OP_ASGN_DATE) as SERVICE_ID ,
    GENERATE_YMD(a.OP_ASGN_DATE) as DATE_SERV ,
    c.ph_drug_oppp as DID ,
    c.PH_UNIT_DES as UNIT ,
    '' as UNIT_PACKING ,
    sum(
    case
        when b.PH_DOC_TYPE='PAYOPD'
        then b.PH_PAY_QNTY
        when b.PH_DOC_TYPE='RETOPD'
        then -b.PH_RET_QNTY
    end
    ) as AMOUNT ,
    sum(
    case
        when b.PH_DOC_TYPE='PAYOPD'
        then (b.PH_PAY_QNTY*b.PH_PRI)
        when b.PH_DOC_TYPE='RETOPD'
        then -(b.PH_RET_QNTY*b.PH_PRI)
    end
    ) as DRUGPRIC ,
    c.UNITCOST as DRUGCOST ,
    GENERATE_YMD(a.OP_ASGN_DATE) as NOTEDATE,
    '1' as ACTIVE
from pht_ohreq a
left join
    opt_assign d on a.PB_CMP_CD=d.PB_CMP_CD
    and a.OP_VT_DATE=d.OP_VT_DATE
    and a.OP_VT_NO=d.OP_VT_NO
    and a.OP_ASGN_DATE=d.OP_ASGN_DATE
    and a.OP_ASGN_NO=d.OP_ASGN_NO
left join
    pbm_cmp e on(a.PB_CMP_CD=e.pb_cmp_cd)
left join
    opm_pt f on(a.OP_HN=f.op_hn) ,
    pht_odreq b
left join
    PHM_DRUG c on b.PH_DRUG_CD=c.PH_DRUG_CD
where a.PB_CMP_CD=b.PB_CMP_CD
    and a.PB_DEP_CD=b.PB_DEP_CD
    and a.PH_DOC_TYPE=b.PH_DOC_TYPE
    and a.PH_DOC_NO=b.PH_DOC_NO
    and d.FN_PAY_CD in ('Í', 'Á', 'À', '¿', '¾', '»', 'º', '¹', '¸', '·', '¶', 'µ', '´', '³', '²%', '±', '°', '¯', '­', '«', 'ª', '©', '¨', '§', '¦', '¤', '¢', '¡¤', '¡¢', '¡¡', '¡', 'L', 'K', 'J', 'F', 'C', 'B', '18', '17', '16', '15', '14', '12', '13', 'M', 'N')
group by a.PB_CMP_CD,
    a.OP_ASGN_DATE,
    a.OP_ASGN_NO,
    e.pb_nsho_id,
    f.op_id_no,
    c.PH_UNIT_DES,
    c.ph_drug_oppp,
    c.UNITCOST
having sum(
    case
        when b.PH_DOC_TYPE='PAYOPD'
        then b.PH_PAY_QNTY
        when b.PH_DOC_TYPE='RETOPD'
        then -b.PH_RET_QNTY
    end
    )>0
    
drop view F19_OPA1;

create view F19_OPA1
    (
        pb_cmp_cd,
        op_asgn_date,
        OPA_ID,
        PCUCODE,
        SERVICE_ID,
        CID,
        DATE_SERV,
        CHRGITEM,
        AMOUNT,
        NOTEDATE
    ) as
select
    a.pb_cmp_cd,
    h.op_asgn_date,
    GENERATE_PERSON_ID(f.pb_nsho_id, h.OP_ASGN_NO, h.OP_ASGN_DATE)||'1' as OPA_ID,
    f.pb_nsho_id as PCUCODE,
    GENERATE_PERSON_ID(f.pb_nsho_id, h.OP_ASGN_NO, h.OP_ASGN_DATE) as SERVICE_ID,
    j.op_id_no as CID,
    GENERATE_YMD(h.OP_ASGN_DATE) as DATE_SERV,
    k.FN_EXPGRP5_CD as CHRGITEM,
    (
    case
        when rtrim(ltrim(k.FN_EXPGRP5_CD))='9'
        then OPA_DRUG_AMOUNT(h.pb_cmp_cd, h.op_hn, h.op_vt_date, h.op_vt_no, h.op_asgn_date, h.op_asgn_no)
        else sum(a.FN_PAID_AMT)
    end
    ) as AMOUNT,
    GENERATE_YMD(h.OP_ASGN_DATE) as NOTEDATE
from fnt_recept_detail a
left join
    fnt_recept_head h on(h.pb_cmp_cd=a.pb_cmp_cd
    and h.fn_doc_no=a.fn_doc_no
    and h.fn_doc_type=a.fn_doc_type)
left join
    opm_pt_local c on(c.op_hn=h.op_hn
    and c.pb_cmp_cd=h.pb_cmp_cd)
left join
    opt_assign e on (e.pb_cmp_cd=h.pb_cmp_cd
    and e.op_hn=h.op_hn
    and e.op_vt_no=h.op_vt_no
    and e.op_vt_date=h.op_vt_date
    and e.op_asgn_no=h.op_asgn_no
    and e.op_asgn_date=h.op_asgn_date)
left join
    fnm_code k on(k.fn_cd=a.fn_cd)
left join
    opm_pt j on (h.op_hn=j.op_hn)
left join
    pbm_cmp f on(a.PB_CMP_CD=f.pb_cmp_cd)
where h.ip_an=''
    and h.fn_pay_sts=''
    and rtrim(ltrim(k.FN_EXPGRP5_CD))<>'13'
    and h.FN_PAY_CD in ('Í', 'Á', 'À', '¿', '¾', '»', 'º', '¹', '¸', '·', '¶', 'µ', '´', '³', '²%', '±', '°', '¯', '­', '«', 'ª','©', '¨', '§', '¦', '¤', '¢', '¡¤', '¡¢', '¡¡', '¡', 'L', 'K', 'J', 'F', 'C', 'B', '18', '17', '16', '15', '14', '12', '13', 'M', 'N')
group by a.pb_cmp_cd,
    h.pb_cmp_cd,
    h.op_asgn_date,
    f.pb_nsho_id,
    h.OP_ASGN_NO,
    h.OP_VT_DATE,
    k.FN_EXPGRP5_CD,
    j.op_id_no,
    h.fn_pay_cd,
    h.OP_VT_NO,
    h.op_hn
    
    
drop function OPA_DRUG_AMOUNT;
    
create function OPA_DRUG_AMOUNT
    (
        ipb_cmp_cd varchar(20),
        iop_hn varchar(20),
        iop_vt_date date,
        iop_vt_no int,
        iop_asgn_date date,
        iop_asgn_no int
    )
    returns float begin atomic return
    (
    select
        sum(b.ph_pay_qnty*b.ph_pri)
    from PHT_OHREQ a
    left join
        PHT_ODREQ b on(a.PB_CMP_CD=b.PB_CMP_CD
        and a.PH_DOC_TYPE=b.PH_DOC_TYPE
        and a.PH_DOC_NO=b.PH_DOC_NO)
    left join
        PHM_DRUG c on(b.PH_DRUG_CD=c.PH_DRUG_CD)
    where a.pb_cmp_cd=ipb_cmp_cd
        and a.op_hn=iop_hn
        and a.op_vt_date=iop_vt_date
        and a.op_vt_no=iop_vt_no
        and a.op_asgn_date=iop_asgn_date
        and a.op_asgn_no = iop_asgn_no
        and c.PH_TYPE_CD='101'
    );
end



create function OPA_DRUG_AMOUNT(ipb_cmp_cd varchar(20), iop_hn varchar(20), iop_vt_date date,
iop_vt_no int, iop_asgn_date date, iop_asgn_no int)
returns float
begin atomic
  return (select sum(b.ph_pay_qnty*b.ph_pri) from PHT_OHREQ a
    left join PHT_ODREQ b on(a.PB_CMP_CD=b.PB_CMP_CD and a.PH_DOC_TYPE=b.PH_DOC_TYPE and a.PH_DOC_NO=b.PH_DOC_NO)
    where a.pb_cmp_cd=ipb_cmp_cd and a.op_hn=iop_hn and a.op_vt_date=iop_vt_date and a.op_vt_no=iop_vt_no and
    a.op_asgn_date=iop_asgn_date and a.op_asgn_no = iop_asgn_no);
end


select * from PHM_DRUG

select * from PHT_ODREQ b

alter table emm_employee add OP_RISK_ROLE varchar(20) default '1'


select * from emm_employee


drop table scm_risk_role;

create table scm_risk_role
(
       ID BIGINT GENERATED ALWAYS AS IDENTITY (START WITH 1, INCREMENT BY 1, CACHE 20) primary key,
       op_risk_cd varchar(20) default '',
       op_risk_des varchar(255) default '',
       PB_USER_CREATE VARCHAR (20) default '',
       PB_USER_LAST VARCHAR (20) default '',
       PB_USER_NOW VARCHAR (20) default '',
       PB_NOW TIMESTAMP default CURRENT TIMESTAMP
)

insert into scm_risk_role(op_risk_cd, op_risk_des)values('1', '¾¹Ñ¡§Ò¹·ÑÇä»');
insert into scm_risk_role(op_risk_cd, op_risk_des)values('2', 'ËÑÇË¹éÒá¼¹¡');
insert into scm_risk_role(op_risk_cd, op_risk_des)values('3', 'RMC');


create view F13_DRUG(PB_CMP_CD, OP_ASGN_DATE, OP_ASGN_NO, OP_HN_LOCAL, PH_DRUG_OPPP, PH_DRUG_CD, PH_PAY_QNTY,
PH_PRI, PH_UNIT_DES, PH_TRADNAME)
as
select a.PB_CMP_CD
,a.OP_ASGN_DATE
,a.OP_ASGN_NO
,f.OP_HN_LOCAL
,c.PH_DRUG_OPPP
,b.PH_DRUG_CD
,sum(case when b.PH_DOC_TYPE='PAYOPD' then b.PH_PAY_QNTY when b.PH_DOC_TYPE='RETOPD' then -b.PH_RET_QNTY end) as PH_PAY_QNTY
,avg(case when b.PH_DOC_TYPE='PAYOPD' then b.PH_PRI when b.PH_DOC_TYPE='RETOPD' then b.PH_PRI end)  as PH_PRI
,c.PH_UNIT_DES
,c.PH_TRADNAME
from pht_ohreq a
left join  opt_assign d on a.PB_CMP_CD=d.PB_CMP_CD  and a.OP_VT_DATE=d.OP_VT_DATE and a.OP_VT_NO=d.OP_VT_NO
 and a.OP_ASGN_DATE=d.OP_ASGN_DATE and a.OP_ASGN_NO=d.OP_ASGN_NO
left join  pbm_cmp e on(a.PB_CMP_CD=e.pb_cmp_cd)
left join  opm_pt_local f on(a.OP_HN=f.op_hn)
,pht_odreq b,PHM_DRUG c
where a.PB_CMP_CD=b.PB_CMP_CD and a.PB_DEP_CD=b.PB_DEP_CD and a.PH_DOC_TYPE=b.PH_DOC_TYPE and a.PH_DOC_NO=b.PH_DOC_NO
and  b.PH_DRUG_CD=c.PH_DRUG_CD  and c.PH_TYPE_CD in ('101')
and a.PB_CMP_CD ='1' -- and a.OP_ASGN_DATE= '2012-02-01' and a.OP_ASGN_NO=24
group by a.PB_CMP_CD,a.OP_ASGN_DATE,a.OP_ASGN_NO,f.OP_HN_LOCAL,c.PH_DRUG_OPPP,b.PH_DRUG_CD,c.PH_UNIT_DES,c.PH_TRADNAME
having sum(case when b.PH_DOC_TYPE='PAYOPD'  then  b.PH_PAY_QNTY when b.PH_DOC_TYPE='RETOPD'  then -b.PH_RET_QNTY end)>0


create view F19_SERVICE1
    (
        PB_CMP_CD,
        OP_ASGN_DATE,
        SERVICE_ID,
        PCUCODE,
        HN,
        CID,
        DATE_SERV,
        TIME_SERVICE,
        LOCATE,
        PTTYPE,
        INTIME,
        PRICE,
        INSTYPE,
        INSID,
        MAIN,
        PAY,
        REFERIN,
        REFINHOS,
        REFEROUT,
        REFOUHOS,
        NOTEDATE,
        ACTIVE
    ) as
select
    a.PB_CMP_CD,
    a.OP_ASGN_DATE,
    GENERATE_PERSON_ID(f.pb_nsho_id, a.OP_ASGN_NO, a.OP_ASGN_DATE) as SERVICE_ID,
    f.pb_nsho_id as PCUCODE,
    e.op_hn_local as HN,
    c.op_id_no as CID,
    GENERATE_YMD(a.OP_ASGN_DATE) as DATE_SERV,
    GENERATE_TIME(b.OP_ASGN_TIME) as TIME_SERVICE,
    '' as LOCATE,
    '' as PTTYPE,
    '1' as INTIME, --GENERATE_PRICE(a.PB_CMP_CD, a.FN_DOC_NO, a.FN_DOC_TYPE) as PRICE,
    generate_pay_drug(a.pb_cmp_cd, a.op_hn, a.op_vt_date, a.op_vt_no, a.op_asgn_date, a.op_asgn_no) as PRICE,
    '' as INSTYPE,
    '' as INSID,
    f.pb_nsho_id as MAIN, --GENERATE_PAY(a.PB_CMP_CD, a.FN_DOC_NO, a.FN_DOC_TYPE) as PAY,
    generate_pay_drug(a.pb_cmp_cd, a.op_hn, a.op_vt_date, a.op_vt_no, a.op_asgn_date, a.op_asgn_no) as PAY,
    '0' as REFERIN,
    '' as REFINHOS,
    '' as REFEROUT,
    '' as REFOUHOS,
    GENERATE_YMD(a.OP_ASGN_DATE) as NOTEDATE,
    '1' as ACTIVE
from fnt_recept_head a
left join
    opt_assign b on(a.PB_CMP_CD=b.PB_CMP_CD
    and a.OP_HN=b.op_hn
    and a.OP_VT_DATE=b.OP_VT_DATE
    and a.OP_VT_NO=b.OP_VT_NO
    and a.OP_ASGN_DATE=b.OP_ASGN_DATE
    and a.OP_ASGN_NO=b.OP_ASGN_NO)
left join
    opm_pt c on(a.OP_HN=c.op_hn)
left join
    opm_pt_local e on(a.PB_CMP_CD=e.pb_cmp_cd
    and a.OP_HN=e.op_hn)
left join
    pbm_cmp f on(a.PB_CMP_CD=f.pb_cmp_cd)
where a.FN_PAY_STS=''
    and
    (
        a.FN_DOC_TYPE in ('001', '002','003')
    )
    and a.FN_PAY_CD in ('Í', 'Á', 'À', '¿', '¾', '»', 'º', '¹', '¸', '·', '¶', 'µ', '´', '³', '²%', '±', '°', '¯', '­', '«', 'ª', '©', '¨', '§', '¦', '¤', '¢', '¡¤', '¡¢', '¡¡', '¡', 'L', 'K', 'J', 'F', 'C', 'B', '18', '17', '16', '15', '14', '12', '13', 'M', 'N')
    
    
drop view F13_DRUG;
    
create view F13_DRUG
    (
        PB_CMP_CD,
        OP_ASGN_DATE,
        OP_ASGN_NO,
        OP_HN_LOCAL,
        PH_DRUG_OPPP,
        PH_DRUG_CD,
        PH_PAY_QNTY,
        PH_PRI,
        PH_UNIT_DES,
        PH_TRADNAME,
        FN_PAY_CD
    ) as
select
    a.PB_CMP_CD ,
    a.OP_ASGN_DATE ,
    a.OP_ASGN_NO ,
    f.OP_HN_LOCAL ,
    c.PH_DRUG_OPPP ,
    b.PH_DRUG_CD ,
    sum(
    case
        when b.PH_DOC_TYPE='PAYOPD'
        then b.PH_PAY_QNTY
        when b.PH_DOC_TYPE='RETOPD'
        then -b.PH_RET_QNTY
    end
    ) as PH_PAY_QNTY ,
    --sum(
--    case
--        when b.PH_DOC_TYPE='PAYOPD'
--        then b.PH_PAY_QNTY
--        when b.PH_DOC_TYPE='RETOPD'
--        then -b.PH_RET_QNTY
--    end
--    )*
    avg(
    case
        when b.PH_DOC_TYPE='PAYOPD'
        then b.PH_PRI
        when b.PH_DOC_TYPE='RETOPD'
        then b.PH_PRI
    end
    ) as PH_PRI ,
    c.PH_UNIT_DES ,
    c.PH_TRADNAME,
    d.FN_PAY_CD
from pht_ohreq a
left join
    opt_assign d on a.PB_CMP_CD=d.PB_CMP_CD
    and a.OP_VT_DATE=d.OP_VT_DATE
    and a.OP_VT_NO=d.OP_VT_NO
    and a.OP_ASGN_DATE=d.OP_ASGN_DATE
    and a.OP_ASGN_NO=d.OP_ASGN_NO
left join
    pbm_cmp e on(a.PB_CMP_CD=e.pb_cmp_cd)
left join
    opm_pt_local f on(a.OP_HN=f.op_hn) ,
    pht_odreq b,
    PHM_DRUG c
where a.PB_CMP_CD=b.PB_CMP_CD
    and a.PB_DEP_CD=b.PB_DEP_CD
    and a.PH_DOC_TYPE=b.PH_DOC_TYPE
    and a.PH_DOC_NO=b.PH_DOC_NO
    and b.PH_DRUG_CD=c.PH_DRUG_CD
    and c.PH_TYPE_CD in ('101')
    and a.PB_CMP_CD ='1' -- and a.OP_ASGN_DATE= '2012-02-01' and a.OP_ASGN_NO=24
group by a.PB_CMP_CD,
    a.OP_ASGN_DATE,
    a.OP_ASGN_NO,
    f.OP_HN_LOCAL,
    c.PH_DRUG_OPPP,
    b.PH_DRUG_CD,
    c.PH_UNIT_DES,
    c.PH_TRADNAME,
    d.FN_PAY_CD
having sum(
    case
        when b.PH_DOC_TYPE='PAYOPD'
        then b.PH_PAY_QNTY
        when b.PH_DOC_TYPE='RETOPD'
        then -b.PH_RET_QNTY
    end
    )>0
    
    
    
CHA_F13
F19_OPA1

create view F19_OPA1
    (
        pb_cmp_cd,
        op_asgn_date,
        OPA_ID,
        PCUCODE,
        SERVICE_ID,
        CID,
        DATE_SERV,
        CHRGITEM,
        AMOUNT,
        NOTEDATE
    ) as
select
    a.pb_cmp_cd,
    h.op_asgn_date,
    GENERATE_PERSON_ID(f.pb_nsho_id, h.OP_ASGN_NO, h.OP_ASGN_DATE)||'1' as OPA_ID,
    f.pb_nsho_id as PCUCODE,
    GENERATE_PERSON_ID(f.pb_nsho_id, h.OP_ASGN_NO, h.OP_ASGN_DATE) as SERVICE_ID,
    j.op_id_no as CID,
    GENERATE_YMD(h.OP_ASGN_DATE) as DATE_SERV,
    k.FN_EXPGRP5_CD as CHRGITEM,
    (
    case
        when rtrim(ltrim(k.FN_EXPGRP5_CD))='9'
        then OPA_DRUG_AMOUNT(h.pb_cmp_cd, h.op_hn, h.op_vt_date, h.op_vt_no, h.op_asgn_date, h.op_asgn_no)
        else sum(a.FN_PAID_AMT)
    end
    ) as AMOUNT,
    GENERATE_YMD(h.OP_ASGN_DATE) as NOTEDATE
from fnt_recept_detail a
left join
    fnt_recept_head h on(h.pb_cmp_cd=a.pb_cmp_cd
    and h.fn_doc_no=a.fn_doc_no
    and h.fn_doc_type=a.fn_doc_type)
left join
    opm_pt_local c on(c.op_hn=h.op_hn
    and c.pb_cmp_cd=h.pb_cmp_cd)
left join
    opt_assign e on (e.pb_cmp_cd=h.pb_cmp_cd
    and e.op_hn=h.op_hn
    and e.op_vt_no=h.op_vt_no
    and e.op_vt_date=h.op_vt_date
    and e.op_asgn_no=h.op_asgn_no
    and e.op_asgn_date=h.op_asgn_date)
left join
    fnm_code k on(k.fn_cd=a.fn_cd)
left join
    opm_pt j on (h.op_hn=j.op_hn)
left join
    pbm_cmp f on(a.PB_CMP_CD=f.pb_cmp_cd)
where h.ip_an=''
    and h.fn_pay_sts=''
    and rtrim(ltrim(k.FN_EXPGRP5_CD))<>'13'
    and h.FN_PAY_CD in ('?', '?', '?', '?', '?', '?', '?', '?', '?', '?', '?', '?', '?', '?', '?%', '?', '?', '?', '?', '?', '?','?', '?', '?', '?', '?', '?', '??', '??', '??', '?', 'L', 'K', 'J', 'F', 'C', 'B', '18', '17', '16', '15', '14', '12', '13', 'M', 'N')
group by a.pb_cmp_cd,
    h.pb_cmp_cd,
    h.op_asgn_date,
    f.pb_nsho_id,
    h.OP_ASGN_NO,
    h.OP_VT_DATE,
    k.FN_EXPGRP5_CD,
    j.op_id_no,
    h.fn_pay_cd,
    h.OP_VT_NO,
    h.op_hn


create view cha_f13
    (
        pb_cmp_cd,
        op_hn_local,
        op_asgn_date,
        FN_EXPGRP4_CD,
        FN_PAID_AMT,
        op_id_no,
        op_asgn_no,
        ip_an,
        fn_pay_cd
    ) as
select
    a.pb_cmp_cd,
    c.op_hn_local,
    b.op_asgn_date,
    k.FN_EXPGRP4_CD,
    sum(a.FN_PAID_AMT),
    j.op_id_no,
    b.op_asgn_no,
    h.ip_an,
    h.fn_pay_cd
from fnt_recept_detail a
left join
    fnt_recept_head h on(h.pb_cmp_cd=a.pb_cmp_cd
    and h.fn_doc_no=a.fn_doc_no
    and h.fn_doc_type=a.fn_doc_type)
left join
    ipt_visit b on (b.ip_cmp_cd=h.pb_cmp_cd
    and b.ip_an=h.ip_an)
left join
    opm_pt_local c on(c.op_hn=h.op_hn
    and c.pb_cmp_cd=h.pb_cmp_cd)
left join
    opt_assign e on (e.pb_cmp_cd=b.ip_cmp_cd
    and e.op_hn=b.op_hn
    and e.op_vt_no=b.op_vt_no
    and e.op_vt_date=b.op_vt_date
    and e.op_asgn_no=b.op_asgn_no
    and e.op_asgn_date=b.op_asgn_date)
left join
    fnm_code k on(k.fn_cd=a.fn_cd)
left join
    opm_pt j on (h.op_hn=j.op_hn)
where h.ip_an<>''
    and h.fn_pay_sts=''
group by a.pb_cmp_cd,
    c.op_hn_local,
    b.op_asgn_date,
    k.FN_EXPGRP4_CD,
    j.op_id_no,
    b.op_asgn_no,
    h.ip_an,
    h.fn_pay_cd
union all
select
    a.pb_cmp_cd,
    c.op_hn_local,
    h.op_asgn_date,
    k.FN_EXPGRP4_CD,
    sum(a.FN_PAID_AMT),
    j.op_id_no,
    h.op_asgn_no,
    '' as ip_an,
    h.fn_pay_cd
from fnt_recept_detail a
left join
    fnt_recept_head h on(h.pb_cmp_cd=a.pb_cmp_cd
    and h.fn_doc_no=a.fn_doc_no
    and h.fn_doc_type=a.fn_doc_type)
left join
    opm_pt_local c on(c.op_hn=h.op_hn
    and c.pb_cmp_cd=h.pb_cmp_cd)
left join
    opt_assign e on (e.pb_cmp_cd=h.pb_cmp_cd
    and e.op_hn=h.op_hn
    and e.op_vt_no=h.op_vt_no
    and e.op_vt_date=h.op_vt_date
    and e.op_asgn_no=h.op_asgn_no
    and e.op_asgn_date=h.op_asgn_date)
left join
    fnm_code k on(k.fn_cd=a.fn_cd)
left join
    opm_pt j on (h.op_hn=j.op_hn)
where h.ip_an=''
    and h.fn_pay_sts=''
group by a.pb_cmp_cd,
    c.op_hn_local,
    h.op_asgn_date,
    k.FN_EXPGRP4_CD,
    j.op_id_no,
    h.op_asgn_no,
    h.fn_pay_cd
    
    
drop view cha_f13;


    
select
    a.pb_cmp_cd,
    c.op_hn_local,
    b.op_asgn_date,
    k.FN_EXPGRP4_CD,
    sum(a.FN_PAID_AMT),
    j.op_id_no,
    b.op_asgn_no,
    h.ip_an,
    h.fn_pay_cd
from fnt_recept_detail a
left join
    fnt_recept_head h on(h.pb_cmp_cd=a.pb_cmp_cd
    and h.fn_doc_no=a.fn_doc_no
    and h.fn_doc_type=a.fn_doc_type)
left join
    ipt_visit b on (b.ip_cmp_cd=h.pb_cmp_cd
    and b.ip_an=h.ip_an)
left join
    opm_pt_local c on(c.op_hn=h.op_hn
    and c.pb_cmp_cd=h.pb_cmp_cd)
left join
    opt_assign e on (e.pb_cmp_cd=b.ip_cmp_cd
    and e.op_hn=b.op_hn
    and e.op_vt_no=b.op_vt_no
    and e.op_vt_date=b.op_vt_date
    and e.op_asgn_no=b.op_asgn_no
    and e.op_asgn_date=b.op_asgn_date)
left join
    fnm_code k on(k.fn_cd=a.fn_cd)
left join
    opm_pt j on (h.op_hn=j.op_hn)
where h.ip_an<>''
    and h.fn_pay_sts=''
group by a.pb_cmp_cd,
    c.op_hn_local,
    b.op_asgn_date,
    k.FN_EXPGRP4_CD,
    j.op_id_no,
    b.op_asgn_no,
    h.ip_an,
    h.fn_pay_cd
union all


create function OPA_DRUG_AMOUNT
    (
        ipb_cmp_cd varchar(20),
        iop_hn varchar(20),
        iop_vt_date date,
        iop_vt_no int,
        iop_asgn_date date,
        iop_asgn_no int
    )
    returns float begin atomic return
    (
    select
        sum(b.ph_pay_qnty*b.ph_pri)
    from PHT_OHREQ a
    left join
        PHT_ODREQ b on(a.PB_CMP_CD=b.PB_CMP_CD
        and a.PH_DOC_TYPE=b.PH_DOC_TYPE
        and a.PH_DOC_NO=b.PH_DOC_NO)
    left join
        PHM_DRUG c on(b.PH_DRUG_CD=c.PH_DRUG_CD)
    where a.pb_cmp_cd=ipb_cmp_cd
        and a.op_hn=iop_hn
        and a.op_vt_date=iop_vt_date
        and a.op_vt_no=iop_vt_no
        and a.op_asgn_date=iop_asgn_date
        and a.op_asgn_no = iop_asgn_no
        and c.PH_TYPE_CD='101'
    );
end


select
    a.pb_cmp_cd,
    c.op_hn_local,
    h.op_asgn_date,
    k.FN_EXPGRP4_CD,
    (
    case
        when rtrim(ltrim(k.FN_EXPGRP4_CD))='05'
        then OPA_DRUG_AMOUNT(h.pb_cmp_cd, h.op_hn, h.op_vt_date, h.op_vt_no, h.op_asgn_date, h.op_asgn_no)
        else sum(a.FN_PAID_AMT)
    end
    ) as AMOUNT,
    sum(a.FN_PAID_AMT),
    j.op_id_no,
    h.op_asgn_no,
    '' as ip_an,
    h.fn_pay_cd
from fnt_recept_detail a
left join
    fnt_recept_head h on(h.pb_cmp_cd=a.pb_cmp_cd
    and h.fn_doc_no=a.fn_doc_no
    and h.fn_doc_type=a.fn_doc_type)
left join
    opm_pt_local c on(c.op_hn=h.op_hn
    and c.pb_cmp_cd=h.pb_cmp_cd)
left join
    opt_assign e on (e.pb_cmp_cd=h.pb_cmp_cd
    and e.op_hn=h.op_hn
    and e.op_vt_no=h.op_vt_no
    and e.op_vt_date=h.op_vt_date
    and e.op_asgn_no=h.op_asgn_no
    and e.op_asgn_date=h.op_asgn_date)
left join
    fnm_code k on(k.fn_cd=a.fn_cd)
left join
    opm_pt j on (h.op_hn=j.op_hn)
where h.ip_an='' and h.op_hn='2006033254' and h.pb_cmp_cd='1' and h.op_vt_date='2011-12-01'
    and h.fn_pay_sts=''
group by a.pb_cmp_cd,
    c.op_hn_local,
    h.op_asgn_date,
    k.FN_EXPGRP4_CD,
    j.op_id_no,
    h.op_asgn_no,
    h.fn_pay_cd,
    h.pb_cmp_cd,
    h.op_hn, h.op_vt_date, h.op_vt_no, h.op_asgn_date, h.op_asgn_no
