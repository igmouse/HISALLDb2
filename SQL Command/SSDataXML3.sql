select * from syscat.procedures where procname='P_INSERT_BILLTRAN';

drop procedure p_insert_BILLTRAN1;

create procedure p_insert_BILLTRAN1(in ipb_cmp_cd varchar(20), in ifn_doc_no varchar(20), in ifn_doc_type varchar(20), in iSessionId varchar(20))
LANGUAGE SQL
BEGIN NOT ATOMIC
--   TRAN
     declare charge double default 0;
     declare icd10_check varchar(20) default '';
     set icd10_check = (select PB_CMP_CD from v_opdx where pb_cmp_cd=ipb_cmp_cd and InvNo=ifn_doc_no and fn_doc_type=ifn_doc_type fetch first 1 rows only);
     if (icd10_check is null or icd10_check='') then
        return -1;
     end if;

     insert into SDT_BILLTRAN (pb_cmp_cd, hn, op_hn, fn_doc_type,
         op_vt_date, op_vt_no, op_asgn_date, op_asgn_no,
         DTTran, Invno, Amount, TFlag, pid, Name, op_name, op_sname,
         HMAIN, HCODE, PayPlan, ClaimAmt, OtherPayPlan, HIS_SessionId, HN_LOCAL, pfx, fn_doc_datetime)
         select a.PB_CMP_CD, substr(c.op_hn_local, 3, 8), a.OP_HN, a.FN_DOC_TYPE,
                a.OP_VT_DATE, a.OP_VT_NO, a.OP_ASGN_DATE, a.OP_ASGN_NO,
                a.pb_now, a.FN_DOC_NO, sum(f.fn_paid_amt), 'A',
                b.op_id_no, PTNAME(a.OP_HN), b.op_name, b.op_sname,
                g.pb_nsho_id, g.pb_nsho_id, '80',
                sum(f.fn_paid_amt), '0', iSessionId, c.op_hn_local, b.pb_pfx_des, a.pb_now
       from FNT_RECEPT_HEAD a
       left join opm_pt b on (a.OP_HN=b.op_hn)
       left join opm_pt_local c on (a.PB_CMP_CD=c.pb_cmp_cd and a.OP_HN=c.op_hn)
       left join fnt_recept_detail f on (a.PB_CMP_CD=f.pb_cmp_cd and a.fn_doc_no=f.fn_doc_no and a.FN_DOC_TYPE=f.FN_DOC_TYPE)
       left join PBM_CMP g on (a.PB_CMP_CD=g.pb_cmp_cd)
       where a.pb_cmp_cd=ipb_cmp_cd and --a.op_hn=iop_hn and
       a.fn_doc_no=ifn_doc_no and a.fn_doc_type=ifn_doc_type
       group by a.PB_CMP_CD, a.FN_DOC_DATE, a.FN_DOC_NO, a.FN_DOC_TYPE, a.OP_HN,
                a.OP_VT_DATE, a.OP_VT_NO, a.OP_ASGN_DATE, a.OP_ASGN_NO,
                a.FN_DOC_DATE, a.FN_DOC_NO, b.op_id_no, g.pb_nsho_id, c.op_hn_local, b.op_name, b.op_sname, b.pb_pfx_des, a.pb_now;
--   TRAN ITEMS
       insert into SDT_BILLITEMS (PB_CMP_CD, FN_DOC_TYPE, OP_HN, OP_VT_DATE, OP_VT_NO, OP_ASGN_DATE, OP_ASGN_NO, INVNO,
         SVDATE, BILLMUAD, LCCODE, STDCODE, DESC, QTY, UP, CHARGEAMT, CLAIMUP, CHARGEAMOUNT, SVREFID, CLAIMCAT, HIS_SessionId, PACKSIZE, SIGCODE, SIGTEXT)
       select PB_CMP_CD, FN_DOC_TYPE, OP_HN, OP_VT_DATE, OP_VT_NO, OP_ASGN_DATE, OP_ASGN_NO, INVNO,
         SVDATE, BILLMUAD, coalesce(LCCODE, ''), coalesce(STDCODE, ''), coalesce(DESC, ''), QTY, UP, CHARGEAMT, CLAIMUP, CHARGEAMOUNT, coalesce(SVREFID, ''), CLAIMCAT, iSessionId, coalesce(PACKSIZE, ''), coalesce(SIGCODE, ''), coalesce(SIGTEXT, '')
         from V_ITEMS_SSDATA2_3 where pb_cmp_cd=ipb_cmp_cd and --op_hn=iop_hn and
         INVNO=ifn_doc_no and fn_doc_type=ifn_doc_type;
       --set error = 'SDT_BILLITEMS';
       -- Dispensing
       insert into SDT_BillDisp(PB_CMP_CD, FN_DOC_TYPE, OP_HN, OP_VT_DATE, OP_VT_NO, OP_ASGN_DATE,
        OP_ASGN_NO, DISPID, INVNO, PID, PRESCDT, DISPDT, PRESCB, ITEMCNT, CHARGEAMT, CLAIMAMT, PAID, HIS_SessionId)
       select PB_CMP_CD, FN_DOC_TYPE, OP_HN, OP_VT_DATE, OP_VT_NO, OP_ASGN_DATE,
        OP_ASGN_NO, DISPID, INVNO, PID, PRESCDT, DISPDT, coalesce(PRESCB, '0001'), ITEMCNT, coalesce(CHARGEAMT, 0), coalesce(CLAIMAMT, 0), coalesce(PAID, 0), iSessionId
        from v_bill_disp2 a where a.PB_CMP_CD=ipb_cmp_cd
             and a.InvNo=ifn_doc_no
             and a.FN_DOC_TYPE=ifn_doc_type;
       --set error = 'SDT_BillDisp';
       
       -- Dispensing ITEMS
       insert into SDT_BillDispItems(PB_CMP_CD, FN_DOC_TYPE, OP_HN, OP_VT_DATE, OP_VT_NO, OP_ASGN_DATE, OP_ASGN_NO, INVNO,
       DISPID, PRDCAT, HOSPDRGID, DRGID, PACKSIZE,	SIGCODE, SIGTEXT, QUANTITY, UNITPRICE, CHARGEAMT, HIS_SessionId)
       select PB_CMP_CD, FN_DOC_TYPE, OP_HN, OP_VT_DATE, OP_VT_NO, OP_ASGN_DATE, OP_ASGN_NO, INVNO,
       DISPID, PRDCAT, HOSPDRGID, DRGID, PACKSIZE,	SIGCODE, SIGTEXT, QUANTITY, UNITPRICE, CHARGEAMT, iSessionId from v_despenseditems1_2
       WHERE PB_CMP_CD=ipb_cmp_cd
           AND FN_DOC_TYPE=ifn_doc_type
           AND INVNO=ifn_doc_no;
       --set error = 'SDT_BillDispItems';
       --  OPServices
       insert into SDT_OPServices(PB_CMP_CD, FN_DOC_TYPE, OP_HN, OP_VT_DATE, OP_VT_NO, OP_ASGN_DATE, OP_ASGN_NO, INVNO, SVID, CLASSX, HCODE, PID, CAREACCOUNT, TYPESERV, TYPEIN, TYPEOUT, DTAPPOINT, SVPID, CLINIC, BEGDT, ENDDT, SVCHARGE, CLAIMCAT, OrderId, HIS_SessionId, CODESET)
       select PB_CMP_CD, FN_DOC_TYPE, OP_HN, OP_VT_DATE, OP_VT_NO, OP_ASGN_DATE, OP_ASGN_NO, INVNO, coalesce(SVID, ''), coalesce(CLASS, ''), coalesce(HCODE, ''), coalesce(PID, ''), coalesce(CAREACCOUNT, ''), '', coalesce(TYPEIN, ''), coalesce(TYPEOUT, ''), coalesce(DTAPPOINT, ''), coalesce(SVPID, ''), coalesce(CLINIC, ''), BEGDT, ENDDT, coalesce(SVCHARGE, 0), coalesce(CLAIMCAT, ''), 1, iSessionId, 'TT'
       from v_opservice_ec where pb_cmp_cd=ipb_cmp_cd and InvNo=ifn_doc_no and fn_doc_type=ifn_doc_type;-- fetch first 1 rows only;
       
                 insert into  SDT_OPServices(PB_CMP_CD, FN_DOC_TYPE, OP_HN, OP_VT_DATE, OP_VT_NO, OP_ASGN_DATE, OP_ASGN_NO, INVNO, SVID, CLASSX, HCODE, PID, CAREACCOUNT, TYPESERV, TYPEIN, TYPEOUT, DTAPPOINT, SVPID, CLINIC, BEGDT, ENDDT, SVCHARGE, CLAIMCAT, OrderId, HIS_SessionId)
                 select PB_CMP_CD, FN_DOC_TYPE, OP_HN, OP_VT_DATE, OP_VT_NO, OP_ASGN_DATE, OP_ASGN_NO, INVNO, coalesce(SVID, ''), coalesce(CLASS, ''), coalesce(HCODE, ''), coalesce(PID, ''), coalesce(CAREACCOUNT, ''), '', coalesce(TYPEIN, ''), coalesce(TYPEOUT, ''), coalesce(DTAPPOINT, ''), coalesce(SVPID, ''), coalesce(CLINIC, ''), BEGDT, ENDDT, coalesce(SVCHARGE, 0), coalesce(CLAIMCAT, ''), 2, iSessionId
                              from v_opservice_xr where pb_cmp_cd=ipb_cmp_cd and InvNo=ifn_doc_no and fn_doc_type=ifn_doc_type;

                 insert into  SDT_OPServices(PB_CMP_CD, FN_DOC_TYPE, OP_HN, OP_VT_DATE, OP_VT_NO, OP_ASGN_DATE, OP_ASGN_NO, INVNO, SVID, CLASSX, HCODE, PID, CAREACCOUNT, TYPESERV, TYPEIN, TYPEOUT, DTAPPOINT, SVPID, CLINIC, BEGDT, ENDDT, SVCHARGE, CLAIMCAT, OrderId, HIS_SessionId)
                 select PB_CMP_CD, FN_DOC_TYPE, OP_HN, OP_VT_DATE, OP_VT_NO, OP_ASGN_DATE, OP_ASGN_NO, INVNO, coalesce(SVID, ''), coalesce(CLASS, ''), coalesce(HCODE, ''), coalesce(PID, ''), coalesce(CAREACCOUNT, ''), '', coalesce(TYPEIN, ''), coalesce(TYPEOUT, ''), coalesce(DTAPPOINT, ''), coalesce(SVPID, ''), coalesce(CLINIC, ''), BEGDT, ENDDT, coalesce(SVCHARGE, 0), coalesce(CLAIMCAT, ''), 3, iSessionId
                              from v_opservice_lb where pb_cmp_cd=ipb_cmp_cd and InvNo=ifn_doc_no and fn_doc_type=ifn_doc_type;

                 insert into  SDT_OPServices(PB_CMP_CD, FN_DOC_TYPE, OP_HN, OP_VT_DATE, OP_VT_NO, OP_ASGN_DATE, OP_ASGN_NO, INVNO, SVID, CLASSX, HCODE, PID, CAREACCOUNT, TYPESERV, TYPEIN, TYPEOUT, DTAPPOINT, SVPID, CLINIC, BEGDT, ENDDT, SVCHARGE, CLAIMCAT, OrderId, HIS_SessionId)
                 select PB_CMP_CD, FN_DOC_TYPE, OP_HN, OP_VT_DATE, OP_VT_NO, OP_ASGN_DATE, OP_ASGN_NO, INVNO, coalesce(SVID, ''), coalesce(CLASS, ''), coalesce(HCODE, ''), coalesce(PID, ''), coalesce(CAREACCOUNT, ''), '', coalesce(TYPEIN, ''), coalesce(TYPEOUT, ''), coalesce(DTAPPOINT, ''), coalesce(SVPID, ''), coalesce(CLINIC, ''), BEGDT, ENDDT, coalesce(SVCHARGE, 0), coalesce(CLAIMCAT, ''), 4, iSessionId
                              from v_opservice_or1 where pb_cmp_cd=ipb_cmp_cd and InvNo=ifn_doc_no and fn_doc_type=ifn_doc_type;

       insert into SDT_OPDx(PB_CMP_CD, FN_DOC_TYPE, OP_HN, OP_VT_DATE, OP_VT_NO, OP_ASGN_DATE, OP_ASGN_NO, INVNO, CLASSX, SL, SVID, CODESET, CODE, DESC, HIS_SessionId)
       --select PB_CMP_CD, FN_DOC_TYPE, OP_HN, OP_VT_DATE, OP_VT_NO, OP_ASGN_DATE, OP_ASGN_NO, INVNO, coalesce(CLASS, ''), ROW_NUMBER() OVER () as ls, coalesce(SVID, ''), coalesce(CODESET, ''), coalesce(CODE, ''), coalesce(DESC, ''), iSessionId
       select PB_CMP_CD, FN_DOC_TYPE, OP_HN, OP_VT_DATE, OP_VT_NO, OP_ASGN_DATE, OP_ASGN_NO, INVNO, coalesce(CLASS, ''), ROW_NUMBER() OVER () as ls, coalesce(SVID, ''), 'IT', coalesce(CODE, ''), coalesce(DESC, ''), iSessionId
                              from v_opdx where pb_cmp_cd=ipb_cmp_cd and InvNo=ifn_doc_no and fn_doc_type=ifn_doc_type;
       --set error = 'SDT_OPDx 10';
       insert into SDT_OPDx(PB_CMP_CD, FN_DOC_TYPE, OP_HN, OP_VT_DATE, OP_VT_NO, OP_ASGN_DATE, OP_ASGN_NO, INVNO, CLASSX, SL, SVID, CODESET, CODE, DESC, HIS_SessionId)
       select PB_CMP_CD, FN_DOC_TYPE, OP_HN, OP_VT_DATE, OP_VT_NO, OP_ASGN_DATE, OP_ASGN_NO, INVNO, coalesce(CLASS, ''), ROW_NUMBER() OVER () as ls, coalesce(SVID, ''), 'IN', coalesce(CODE, ''), coalesce(DESC, ''), iSessionId
                                            from v_opdx_or where pb_cmp_cd=ipb_cmp_cd and InvNo=ifn_doc_no and fn_doc_type=ifn_doc_type;
       --set error = 'SDT_OPDx 9';
end


 select * from syscat.views where viewname='V_ITEMS_SSDATA2_2';
 
 
drop view V_ITEMS_SSDATA3_3;
create view V_ITEMS_SSDATA3_3
as
select a.PB_CMP_CD,
    a.FN_DOC_TYPE,
    a.OP_HN,
    a.OP_VT_DATE,
    a.OP_VT_NO,
    a.OP_ASGN_DATE,
    a.OP_ASGN_NO,
    a.INVNO,
    a.SVDATE,
    a.BILLMUAD,
    a.LCCODE,
    a.STDCODE,
    a.DESC,
    a.CHARGEAMT/a.UP as QTY,
    a.UP,
    a.CHARGEAMT,
    a.CLAIMUP,
    a.CHARGEAMOUNT,
    a.SvRefId,
    a.Packsize,
    sigCode,
    sigText,
    a.CLAIMCAT
from V_ITEMS_SSDATA2_3 a
 
drop view V_ITEMS_SSDATA2_3
 
create view V_ITEMS_SSDATA2_3
as
select a.PB_CMP_CD,
    a.FN_DOC_TYPE,
    a.OP_HN,
    a.OP_VT_DATE,
    a.OP_VT_NO,
    a.OP_ASGN_DATE,
    a.OP_ASGN_NO,
    a.INVNO,
    a.SVDATE,
    a.BILLMUAD,
    a.LCCODE,
    a.STDCODE,
    a.DESC,
    sum(a.QTY) as QTY,
    a.UP,
    sum(a.CHARGEAMT) as CHARGEAMT,
    a.CLAIMUP,
    sum(a.CHARGEAMOUNT) as CHARGEAMOUNT,
    --(case a.PHAR when '1' then f_req_no_nhso61_1(a.PB_CMP_CD, a.OP_HN, a.OP_VT_DATE, a.OP_VT_NO, a.OP_ASGN_DATE, a.OP_ASGN_NO, a.LCCODE) else '' end) as SvRefId,
    (case a.PHAR when '1' then a.pb_req_no else '' end) as SvRefId,
    (case a.PHAR when '1' then (select PH_UNIT_DES from PHT_ODREQ where pb_cmp_cd=a.pb_cmp_cd and ph_doc_type='PAYOPD' and ph_doc_no=a.pb_req_no and ph_drug_cd=a.pb_req_cd)
    else '' end) as Packsize,
    (case a.PHAR when '1' then (select PH_DIR_CD from PHT_ODREQ where pb_cmp_cd=a.pb_cmp_cd and ph_doc_type='PAYOPD' and ph_doc_no=a.pb_req_no and ph_drug_cd=a.pb_req_cd)
    else '' end) as sigCode,
    (case a.PHAR when '1' then (select PH_DIR_DES from PHT_ODREQ where pb_cmp_cd=a.pb_cmp_cd and ph_doc_type='PAYOPD' and ph_doc_no=a.pb_req_no and ph_drug_cd=a.pb_req_cd)
    else '' end) as sigText,
    a.CLAIMCAT
from V_ITEMS_SSDATA1_3 a
--inner join
   --PHT_ODREQ b on (b.pb_cmp_cd=a.PB_CMP_CD and b.ph_doc_type='PAYOPD' and b.ph_doc_no=a.pb_req_no and b.ph_drug_cd=a.pb_req_cd)
--where pb_cmp_cd='1' and InvNo='2017000100' and FN_DOC_TYPE='003'
group by
 a.PB_CMP_CD,
    a.FN_DOC_TYPE,
    a.OP_HN,
    a.OP_VT_DATE,
    a.OP_VT_NO,
    a.OP_ASGN_DATE,
    a.OP_ASGN_NO,
    a.INVNO,
    a.SVDATE,
    a.BILLMUAD,
    a.LCCODE,
    a.STDCODE,
    a.DESC,
    a.UP,
    a.CLAIMUP,
    a.PHAR,
    a.CLAIMCAT,
    a.pb_req_no,
    a.pb_req_cd
    
select * from syscat.views where viewname='V_ITEMS_SSDATA1_2';

select * from syscat.views where viewname='V_DESPENSEDITEMS1_1';

create view v_despenseditems1_2
as
SELECT
    PB_CMP_CD,
    FN_DOC_TYPE,
    OP_HN,
    op_hn_local,
    OP_VT_DATE,
    OP_VT_NO,
    OP_ASGN_DATE,
    OP_ASGN_NO,
    INVNO,
    SVDATE,
    BILLMUAD,
    PHAR,
    DISPID,
    PRDCAT,
    HOSPDRGID,
    DRGID,
    (select PH_UNIT_DES from PHT_ODREQ where pb_cmp_cd=a.pb_cmp_cd and ph_doc_type='PAYOPD' and ph_doc_no=a.DISPID and ph_drug_cd=a.HOSPDRGID) as Packsize,
    (select PH_DIR_CD from PHT_ODREQ where pb_cmp_cd=a.pb_cmp_cd and ph_doc_type='PAYOPD' and ph_doc_no=a.DISPID and ph_drug_cd=a.HOSPDRGID) as sigCode,
    (select PH_DIR_DES from PHT_ODREQ where pb_cmp_cd=a.pb_cmp_cd and ph_doc_type='PAYOPD' and ph_doc_no=a.DISPID and ph_drug_cd=a.HOSPDRGID) as sigText,
    QUANTITY,
    UNITPRICE,
    CHARGEAMT
FROM v_despenseditems_2 a
where a.phar<>''

select * from syscat.views where viewname='V_DESPENSEDITEMS_1';

create view v_despenseditems_2
as
SELECT
    a.pb_cmp_cd,
    a.FN_DOC_TYPE,
    a.op_hn,
    s.op_hn_local,
    a.OP_VT_DATE,
    a.OP_VT_NO,
    a.op_asgn_date,
    a.op_asgn_no,
    a.FN_DOC_NO as InvNo,
    f.fn_trn_date as SVDate,
    g.fn_expssdataxml_cd as BillMuad,
    --(case f.pb_req_cd when '' then (select LCCODE from fnm_code_xml where fn_Type='S' and FN_CODE=f.fn_cd) else f.pb_req_cd end) as LCCODE,
--    f_bill_item_61(f.pb_cmp_cd, f.pb_modu_cd, f.pb_req_type, f.pb_req_no, f.pb_req_cd, f.fn_cd) AS STDCode,
--    f_bill_item_des61(f.pb_cmp_cd, f.pb_modu_cd, f.pb_req_type, f.pb_req_no, f.pb_req_cd, f.fn_cd) AS desc,
--    (b.fn_pay/(f.fn_amt/(case f.pb_req_qty when 0 then 1 else f.pb_req_qty end))) qty,
--    (f.fn_amt/(case f.pb_req_qty when 0 then 1 else f.pb_req_qty end)) as up,
--    f.fn_amt as ChargeAmt,
--    (f.fn_amt/(case f.pb_req_qty when 0 then 1 else f.pb_req_qty end)) as ClaimUp,
--    b.fn_pay as ChargeAmount,
    --(case f.fn_cd when '110103' then '1'
--                  when '110301' then '1'
--                  when '110101' then '1'
--                  when '110102' then '1'
--                  when '110104' then '1'
--                  when '110106' then '1'
--                  when '110107' then '1'
--                  when '110108' then '1'
--                  else '' end) as PHAR,
     f_phar_enable(f.fn_cd) as PHAR,
--    'OP1' as ClaimCat,
    f.pb_req_no as DispId,
    '1' as PrdCat,
     (case f.pb_req_cd when '' then (select LCCODE from fnm_code_xml where fn_Type='S' and FN_CODE=f.fn_cd) else f.pb_req_cd end) as Hospdrgid,
     f_bill_item_61_1(f.pb_cmp_cd, f.pb_modu_cd, f.pb_req_type, f.pb_req_no, f.pb_req_cd, f.fn_cd) AS DrgID,
     --'' as dfsCode,
     --'' as dfsText,
     (b.fn_pay/(f.fn_amt/(case f.pb_req_qty when 0 then 1 else f.pb_req_qty end))) as Quantity,
     (f.fn_amt/(case f.pb_req_qty when 0 then 1 else f.pb_req_qty end)) as UnitPrice,
     b.fn_pay as ChargeAmt
--     (select PH_DIR_CD from PHT_ODREQ where pb_cmp_cd=a.pb_cmp_cd and ph_doc_type='PAYOPD' and ph_doc_no=f.pb_req_no) as sigCode,
--     (select PH_DIR_DES from PHT_ODREQ where pb_cmp_cd=a.pb_cmp_cd and ph_doc_type='PAYOPD' and ph_doc_no=f.pb_req_no) as sigText,
FROM FNT_RECEPT_HEAD a
LEFT JOIN
    FNT_RECEPT_DETAIL_opd b ON(a.PB_CMP_CD=b.pb_cmp_cd
    AND a.FN_DOC_NO=b.FN_DOC_NO
    AND a.FN_DOC_TYPE=b.FN_DOC_TYPE)
LEFT JOIN
    fnm_pay c ON(c.fn_pay_cd=a.fn_pay_cd)
LEFT JOIN
    FNT_OP_KEEP f ON(f.recno=b.ref_rec_no)
LEFT JOIN
    fnm_code g ON(g.fn_cd=b.fn_cd)
LEFT JOIN
    opm_pt h ON(h.op_hn=a.op_hn)
LEFT JOIN
    opm_pt_local s ON(s.op_hn=a.op_hn
    AND s.pb_cmp_cd=a.pb_cmp_cd)
LEFT JOIN
    OPT_ASSIGN x ON(x.pb_cmp_cd=a.pb_cmp_cd
    AND x.op_hn=a.op_hn
    AND x.op_vt_date=a.op_vt_date
    AND x.op_vt_no=a.op_vt_no
    AND x.op_asgn_date=a.op_asgn_date
    AND x.op_asgn_no=a.op_asgn_no)
WHERE
    a.fn_pay_sts=''



select * from syscat.functions where funcname='F_REQ_NO_NHSO61_1';

create function f_req_no_nhso61_1(ipb_cmp_cd varchar(20), iOP_HN varchar(20), iOP_VT_DATE date,
iOP_VT_NO int, iOP_ASGN_DATE date, iOP_ASGN_NO int, ipb_req_cd varchar(20))
returns varchar(20)
LANGUAGE SQL
BEGIN ATOMIC
   declare ret varchar(20) default '';
   set ret = (select a.pb_req_no from  fnt_op_keep a where a.pb_cmp_cd=ipb_cmp_cd and a.OP_HN=iOP_HN and a.OP_VT_DATE=iOP_VT_DATE and a.OP_VT_NO=iOP_VT_NO
      and a.OP_ASGN_DATE=iOP_ASGN_DATE and a.OP_ASGN_NO=iOP_ASGN_NO and a.PB_MODU_CD='PHAR' --and a.fn_cd in
      --(select aa.fncd_opd from phm_drug aa where aa.ph_type_cd in ('Z1', 'Z2', 'Z3', 'N3', '102', '101') and aa.fncd_opd<>'' group by aa.fncd_opd)
      --('110103', )
      and a.pb_req_cd=ipb_req_cd fetch first 1 rows only);
   if (ret='' or ret is null) then
      set ret='';
   end if;
   return ret;
end


drop view V_ITEMS_SSDATA1_3;
CREATE view V_ITEMS_SSDATA1_3
as
SELECT
    PB_CMP_CD,
    FN_DOC_TYPE,
    OP_HN,
    OP_VT_DATE,
    OP_VT_NO,
    OP_ASGN_DATE,
    OP_ASGN_NO,
    INVNO,
    SVDATE,
    BILLMUAD,
    LCCODE,
    STDCODE,
    DESC,
    sum(QTY) as QTY,
    UP,
    sum(CHARGEAMT) as CHARGEAMT,
    CLAIMUP,
    sum(CHARGEAMOUNT) as CHARGEAMOUNT,
    PHAR,
    pb_req_no,
    pb_req_cd,
    CLAIMCAT
FROM V_ITEMS_SSDATA_3
--WHERE pb_cmp_cd='1'
--    AND InvNo='2017000100'
--    AND FN_DOC_TYPE='003'
group by
PB_CMP_CD,
    FN_DOC_TYPE,
    OP_HN,
    OP_VT_DATE,
    OP_VT_NO,
    OP_ASGN_DATE,
    OP_ASGN_NO,
    INVNO,
    SVDATE,
    BILLMUAD,
    LCCODE,
    STDCODE,
    DESC,
    UP,
    CLAIMUP,
    PHAR,
    CLAIMCAT,
    pb_req_no,
    pb_req_cd
    
select * from syscat.views where viewname='V_ITEMS_SSDATA_2';


drop view V_ITEMS_SSDATA_3;
CREATE view V_ITEMS_SSDATA_3
as
SELECT
    a.pb_cmp_cd,
    a.FN_DOC_TYPE,
    a.op_hn,
    a.OP_VT_DATE,
    a.OP_VT_NO,
    a.op_asgn_date,
    a.op_asgn_no,
    a.FN_DOC_NO as InvNo,
    f.fn_trn_date as SVDate,
    g.fn_expssdataxml_cd as BillMuad,
    (case f.pb_req_cd when '' then (select LCCODE from fnm_code_xml where fn_Type='S' and FN_CODE=f.fn_cd) else f.pb_req_cd end) as LCCODE,
    f_bill_item_61_1(f.pb_cmp_cd, f.pb_modu_cd, f.pb_req_type, f.pb_req_no, f.pb_req_cd, f.fn_cd) AS STDCode,
    f_bill_item_des61(f.pb_cmp_cd, f.pb_modu_cd, f.pb_req_type, f.pb_req_no, f.pb_req_cd, f.fn_cd) AS desc,
    --(case f.pb_req_qty when 0 then 1 else f.pb_req_qty end) as qty,
    (f.fn_amt/(f.fn_amt/(case f.pb_req_qty when 0 then 1 else f.pb_req_qty end))) qty,
    (f.fn_amt/(case f.pb_req_qty when 0 then 1 else f.pb_req_qty end)) as up,
    f.fn_amt as ChargeAmt,
    --b.fn_pay as ChargeAmt,
    (f.fn_amt/(case f.pb_req_qty when 0 then 1 else f.pb_req_qty end)) as ClaimUp,
    --f.fn_amt as ChargeAmount,
    b.fn_pay as ChargeAmount,
    --f.fn_amt as ChargeAmount,
    --(case f.fn_cd when '110103' then f.pb_req_no else '' end) as SvRefId,
    --(case f.fn_cd when '110103' then '1' when '110301' then '1' else '' end) as PHAR,
    f_phar_enable(f.fn_cd) as PHAR,
    f.pb_req_no,
    f.pb_req_cd,
    --(case f_phar_enable(f.fn_cd) when '1' then (select PH_UNIT_DES from PHT_ODREQ where pb_cmp_cd=a.pb_cmp_cd and ph_doc_type='PAYOPD' and ph_doc_no=f.pb_req_no and ph_drug_cd=f.pb_req_cd)
--    else '' end) as Packsize,
--    (case f_phar_enable(f.fn_cd) when '1' then (select PH_DIR_CD from PHT_ODREQ where pb_cmp_cd=a.pb_cmp_cd and ph_doc_type='PAYOPD' and ph_doc_no=f.pb_req_no and ph_drug_cd=f.pb_req_cd)
--    else '' end) as sigCode,
--    (case f_phar_enable(f.fn_cd) when '1' then (select PH_DIR_DES from PHT_ODREQ where pb_cmp_cd=a.pb_cmp_cd and ph_doc_type='PAYOPD' and ph_doc_no=f.pb_req_no and ph_drug_cd=f.pb_req_cd)
--    else '' end) as sigText,
    'OP1' as ClaimCat
FROM FNT_RECEPT_HEAD a
LEFT JOIN
    FNT_RECEPT_DETAIL_opd b ON(a.PB_CMP_CD=b.pb_cmp_cd
    AND a.FN_DOC_NO=b.FN_DOC_NO
    AND a.FN_DOC_TYPE=b.FN_DOC_TYPE)
LEFT JOIN
    fnm_pay c ON(c.fn_pay_cd=a.fn_pay_cd)
LEFT JOIN
    FNT_OP_KEEP f ON(f.recno=b.ref_rec_no)
LEFT JOIN
    fnm_code g ON(g.fn_cd=b.fn_cd)
LEFT JOIN
    opm_pt h ON(h.op_hn=a.op_hn)
LEFT JOIN
    opm_pt_local s ON(s.op_hn=a.op_hn
    AND s.pb_cmp_cd=a.pb_cmp_cd)
LEFT JOIN
    OPT_ASSIGN x ON(x.pb_cmp_cd=a.pb_cmp_cd
    AND x.op_hn=a.op_hn
    AND x.op_vt_date=a.op_vt_date
    AND x.op_vt_no=a.op_vt_no
    AND x.op_asgn_date=a.op_asgn_date
    AND x.op_asgn_no=a.op_asgn_no)
WHERE --a.pb_cmp_cd='1' and s.op_hn_local='2002009658' and a.op_asgn_date='2013-10-29' and
    a.fn_pay_sts='' --and g.fn_changeitem_cd<>'31'
    and f.fn_amt<>0
    --and a.PB_CMP_CD='1'
    --and a.fn_doc_no='2017000100'
    --and a.FN_DOC_TYPE='003'
    --and g.fn_cd<>'111402'
    --AND a.FN_DOC_TYPE='002'
    --and a.fn_doc_no='2018006706'
    --AND c.fn_pay_cd2='U'
    --AND g.fn_changeitem_cd in ('21', '61', '71', '81', '91', 'A1', 'D1', 'E1', '51', 'H1', 'C1', 'J1') --AND f.pb_req_qty=1 --and a.PB_CMP_CD='1'
    --    --AND
    --    ( ------- -
    --        F.FN_REF_NO<>'' --OR F.FN_REF_NO IS NULL
    --        OR F.PB_REQ_TYPE<>''-- OR F.PB_REQ_TYPE IS NULL
    --        OR F.PB_REQ_NO<>''
    --    ) --AND F.OP_HN='1992005514'



select * from syscat.functions where funcname='F_BILL_ITEM_61';

create function f_bill_item_61_1(ipb_cm_cd varchar(20), imodule varchar(20), ireq_type varchar(20), ireq_no varchar(20), ireq varchar(20), ifn_cd varchar(20))
returns varchar(20)
LANGUAGE SQL
BEGIN ATOMIC
  declare req varchar(20) default '';
--  if (imodule='PHAR') then
--    set req = ireq;
  --if (imodule='XRAY') then
  if (ireq_type='XRAY' or imodule='XRAY') then
    set req = (select b.pb_reimburse_cd
           from XRT_DETAIL a
           left join XRM_CODE b on (a.XR_CD=b.XR_cd and a.XR_GRP=b.xr_grp)
           where a.XR_REQ_NO=ireq_no and a.xr_cd=ireq and a.pb_cmp_cd=ipb_cm_cd fetch first 1 rows only);
  elseif (ireq_type='LAB') then
    set req = (select b.pb_reimburse_cd
           from LBT_DETAIL a
           left join LBM_CODE b on (a.LB_CD=b.LB_cd and a.LB_GRP=b.lb_grp)
           where a.LB_REQ_NO=ireq_no and a.lb_cd=ireq and a.pb_cmp_cd=ipb_cm_cd fetch first 1 rows only);
  elseif (imodule='PHAR') then
    --set req = ireq;
    --set req = (select b.ph_ptucode
--      from PHT_ODREQ a
--      left join PHM_DRUG b on (b.ph_drug_cd=a.ph_drug_cd)
--      where a.ph_doc_no=ireq_no and a.pb_cmp_cd=ipb_cm_cd fetch first 1 rows only);
    set req = (select a.ph_soccode
           from PHM_DRUG a
           where a.ph_drug_cd=ireq);
  elseif (imodule='DENTAL') then
    set req = (select b.pb_reimburse_cd
           from DTT_DETAIL a
           left join DTM_CODE b on (a.DT_CD=b.DT_cd and a.DT_GRP=b.DT_grp)
           where a.DT_REQ_NO=ireq_no and a.DT_cd=ireq and a.pb_cmp_cd=ipb_cm_cd fetch first 1 rows only);
  elseif (imodule='OTHER' or ireq_type='SERVICE') then
    set req = (select b.pb_reimburse_cd
           from SVT_DETAIL a
           left join SVM_CODE b on (a.SV_CD=b.sv_cd and a.sv_GRP_cd=b.sv_grp_cd)
           where a.SV_REQ_NO=ireq_no and a.sv_cd=ireq and a.pb_cmp_cd=ipb_cm_cd fetch first 1 rows only);
  elseif (imodule='Hemo') then
    set req = (select b.pb_reimburse_cd
           from KYT_DETAIL a
           left join KYM_CODE b on (a.KY_CD=b.KY_cd and a.KY_GRP=b.KY_grp)
           where a.KY_REQ_NO=ireq_no and a.KY_cd=ireq and a.pb_cmp_cd=ipb_cm_cd fetch first 1 rows only);
  elseif (ireq_type='PHYSICAL') then
    set req = (select b.pb_reimburse_cd
           from PYT_DETAIL a
           left join PYM_CODE b on (a.pY_CD=b.pY_cd and a.pY_GRP=b.pY_grp)
           where a.PY_REQ_NO=ireq_no and a.PY_cd=ireq and a.pb_cmp_cd=ipb_cm_cd fetch first 1 rows only);
  end if;

  if (req='' or req is null) then
    --set req = ireq;
    set req = (select STDCODE from fnm_code_xml where fn_Type='S' and FN_CODE=ifn_cd);
  end if;

  if (req='' or req is null) then
    set req = ireq;
  end if;
  return req;
end

select * from syscat.views where viewname='V_JCI_CLAIM_OPD'

create view v_jci_claim_opd
as select a.pb_cmp_cd, a.op_hn, c.op_hn_local, a.op_vt_no, a.OP_VT_DATE, a.OP_ASGN_NO, a.OP_ASGN_DATE,
d.op_name||'  '||d.op_sname as pt_name,
a.OP_CHIEF, d.op_id_no, d.op_birth, F_USER_NOW(a.pb_user_now, a.PB_CMP_CD) as user, date(current timestamp) as now,
d.op_tel,timestampdiff (256, char(current timestamp-d.op_birth)) as ages, f_address(a.OP_HN) as address,
FCreateQRCode(a.PB_CMP_CD, c.op_hn_local, a.OP_VT_DATE, a.OP_VT_no, a.OP_ASGN_DATE, a.OP_ASGN_NO, 23) AS QRCode, d.op_sex
from opt_assign a
left join opt_visit b on(b.pb_cmp_cd=a.pb_cmp_cd and b.op_hn=a.op_hn and a.op_vt_no=a.op_vt_no and a.OP_VT_DATE=b.op_vt_date)
left join opm_pt_local c on(c.pb_cmp_cd=a.pb_cmp_cd and c.OP_HN=a.op_hn)
left join opm_pt d on(d.OP_HN=a.op_hn)

select * from doc

FCreateQRCode()

select * from PHM_DRUG where ph_drug_cd='#ZOC-01';

select * from PHM_DRUG where ph_drug_cd='#LOP-02';

select * from OPM_PT_LOCAL where pb_cmp_cd='1' and op_hn_local='2017005893';

select * from OPT_VISIT where pb_cmp_cd='1' and op_hn='2017014783' and op_vt_date='2018-01-09';

select * from OPT_ASSIGN where pb_cmp_cd='1' and op_hn='2017014783' and op_vt_date='2018-01-09';

select * from FNT_OP_KEEP where pb_cmp_cd='1' and op_hn='2017014783' and op_vt_date='2018-01-09';

select * from FNT_RECEPT_DETAIL_OPD where pb_cmp_cd='1' and fn_doc_no='2018006706' and fn_doc_type='003';

select * from opm_pt where

select * from SDT_BILLITEMS


select PB_CMP_CD, FN_DOC_TYPE, OP_HN, OP_VT_DATE, OP_VT_NO, OP_ASGN_DATE, OP_ASGN_NO, INVNO,
         SVDATE, BILLMUAD, coalesce(LCCODE, ''), coalesce(STDCODE, ''), coalesce(DESC, ''), QTY, UP, CHARGEAMT, CLAIMUP, CHARGEAMOUNT, coalesce(SVREFID, '') as SVREFID, CLAIMCAT, --iSessionId,
         coalesce(PACKSIZE, ''), coalesce(SIGCODE, ''), coalesce(SIGTEXT, '')
         from V_ITEMS_SSDATA2_3 where pb_cmp_cd='1' and --op_hn=iop_hn and
         INVNO='2018006706' and fn_doc_type='003';
         
select * from V_ITEMS_SSDATA1_3   where pb_cmp_cd='1' and --op_hn=iop_hn and
         INVNO='2018006706' and fn_doc_type='003';
         
--select * from opm_type

select * from PHM_DRUG

select * from SDT_OPDX

UPDATE SDT_OPDX set SL=1, CODE='9944', DESC='RABIES VACCINATION', PB_USER_LAST=PB_USER_NOW, PB_USER_NOW='UPDATE' where ID=306;

select * from opm_pt where op_hn='2007025402';

update opm_pt set op_birth='2015-07-30 00:00:00' where op_hn='2007025402';

select sum(fn_amt) from fnt_op_keep where pb_cmp_cd='15' and op_hn= '2018021084';

select * from SDT_BILLTRAN

select * from EMM_EMPLOYEE where em_cd='999011';

update EMM_EMPLOYEE set em_sname='' where em_cd='999011'

select phm_ssovendor from PHM_DRUG;

select * from PHM_DRUG where ph_type_cd='101';

select * from PHM_DRUG where ph_soccode<>'';



select * from PHM_TYPE;


select * from SDT_BILLTRAN

select * from OPT_ASSIGN where pb_cmp_cd='1' and op_hn='2014146643' and op_asgn_no=154 and op_vt_date='2018-03-26';

select * from scm_user where pb_user='341111';

select * from OPT_ASSIGN where pb_cmp_cd='1' and op_hn='2017004235' and op_asgn_no=563 and op_vt_date='2018-03-27';

select * from DOCUMENTTOPIC

select * from opt_document_media where pb_cmp_cd='1' and op_hn='2017004235' and op_asgn_no=563 and op_vt_date='2018-03-27';

update opt_document_media set op_status='' where pb_cmp_cd='1' and op_hn='2017004235' and op_asgn_no=562 and op_vt_date='2018-03-27';

update opt_document_media set op_status='F' where pb_cmp_cd='1' and op_hn='2017004235' and op_asgn_no=562 and op_vt_date='2018-03-27';

select * from FNT_OP_KEEP where pb_cmp_cd='1' and op_hn='2017137033' and op_vt_date='2018-01-11';


select * from SDT_BILLTRAN;

select * from SDT_BILLTRAN where pb_cmp_cd='1' and invno='2018014440';


select * from fnt_op_keep where pb_cmp_cd='1' and op_hn='2016008292' and op_vt_date='2018-01-15';

select sum(chargeamt) from SDT_BILLDISPITEMS where pb_cmp_cd='1' and dispid='161/013952';

select * from SDT_BILLDISPITEMS where pb_cmp_cd='1' and dispid='161/013952';

select * from PHT_OHREQ where pb_cmp_cd='1' and ph_doc_no='161/092163' or ph_doc_no='161/092384';

select * from PHT_OHREQ where pb_cmp_cd='1' and ph_doc_no='161/092384';

2009016406

select * from opt_visit where pb_cmp_cd='1' and op_vt_date='2018-04-10' and op_vt_no=

select * from opt_assign where pb_cmp_cd='1' and op_vt_date='2018-04-10' and op_asgn_no=336;

select * from opt_assign where

select * from OPT_ASSIGN where pb_cmp_cd='1' and op_hn='2017004235' and op_vt_date='2018-03-27'

update OPT_ASSIGN set dr_cd='600245' where pb_cmp_cd='1' and op_hn='2017004235' and op_vt_date='2018-03-27' and op_asgn_no=562;
update OPT_ASSIGN set dr_cd='341111' where pb_cmp_cd='1' and op_hn='2017004235' and op_vt_date='2018-03-27' and op_asgn_no=563;

update SDT_BILLTRAN set pb_error='', pb_status='CHANA', PB_SEND_STATUS='JANPHO' where pb_cmp_cd='1' and INVNO='2018014440';

update SDT_BILLTRAN set pb_error='', pb_status='COMPLETE', PB_SEND_STATUS='COMPLETE' where pb_cmp_cd='1' and INVNO=' 2018012148';

select ID, PID, PB_CMP_CD, OP_VT_DATE, OP_VT_NO, OP_ASGN_DATE, OP_ASGN_NO, HN, HN_LOCAL, NAME, pb_send_status, pb_status, pb_now, CLAIMAMT, pb_error from SDT_BILLTRAN where pb_cmp_cd='1' and op_vt_date between '2018-01-15 03:51:03' and '2018-04-11 03:51:03' and pb_staus='';

select * from fnt_recept_detail

select * from FNT_RECEPT_HEAD

select * from fnm_code

select a.IP_ADM_DATE, a.IP_CMP_CD, a.IP_AN, a.OP_HN, a.OP_HN_LOCAL, a.PTNAME, a.SHOW_STS, a.FN_PAY,
a.FN_DISC_AMT, a.FN_PAID_AMT, a.ARREARS, a.IP_DISCHR_STS_CD, a.IP_ADN_TO_WARD_DES
from v_fin_ip_search_rpt2_1 a  where a.IP_cmp_cd='16' and a.ip_dischr_sts_cd='';

select *
from v_fin_ip_search_rpt2_1 a  where a.IP_cmp_cd='16' and a.ip_dischr_sts_cd='';

select * from FNT_RECEPT_HEAD where pb_cmp_cd='16' and ip_an='2018000001';

select a.FN_DOC_DATE, a.FN_DOC_TYPE, a.FN_DOC_NO, b.fn_cd, c.fn_desthi, sum(b.fn_paid_amt) as total
from FNT_RECEPT_HEAD a --on(a.ip_cmp_cd=b.pb_cmp_cd and a.ip_an=b.ip_an)
left join fnt_recept_detail b on(a.pb_cmp_cd=b.pb_cmp_cd and a.fn_doc_no=b.fn_doc_no and a.fn_doc_type=b.fn_doc_type)
left join fnm_code c on(b.fn_cd=c.fn_cd)
where a.ip_an='2018000001' and a.fn_doc_type in ('001', '002', '003') and a.pb_cmp_cd='16' and a.fn_pay_sts=''
group by  a.FN_DOC_DATE, a.FN_DOC_TYPE, a.FN_DOC_NO, b.fn_cd, c.fn_desthi

order by
group by
a.IP_ADM_DATE, a.IP_CMP_CD, a.IP_AN, a.OP_HN, a.OP_HN_LOCAL, a.PTNAME, a.SHOW_STS, a.FN_PAY,
a.FN_DISC_AMT, a.FN_PAID_AMT, a.ARREARS, a.IP_DISCHR_STS_CD, a.IP_ADN_TO_WARD_DES,
d.fn_desthi, c.fn_cd

select * from v_fin_ip_search_rpt2_1 where ip_cmp_cd ='16' and IP_ADM_DATE between '2018-04-01 00:00:00' and '2018-04-18 00:00:00' and ip_dischr_sts_cd='' order by ip_adn_to_ward_des, ip_an

SELECT
    a.FN_DOC_DATE,
    a.FN_DOC_TYPE,
    a.FN_DOC_NO,
    b.fn_cd,
    c.fn_desthi,
    sum(b.fn_paid_amt) AS total
FROM FNT_RECEPT_HEAD a
LEFT JOIN
    fnt_recept_detail b ON(a.pb_cmp_cd=b.pb_cmp_cd
    AND a.fn_doc_no=b.fn_doc_no
    AND a.fn_doc_type=b.fn_doc_type)
LEFT JOIN
    fnm_code c ON(b.fn_cd=c.fn_cd)
WHERE a.ip_an=:ip_an
    AND a.
    AND a.fn_doc_type in ('001', '002', '003')
    AND a.pb_cmp_cd='1'
    AND a.fn_pay_sts=''
GROUP BY a.FN_DOC_DATE,
    a.FN_DOC_TYPE,
    a.FN_DOC_NO,
    b.fn_cd,
    c.fn_desthi
    
select * from v_fin_ip_search_rpt2_1 where ip_cmp_cd ='16' and IP_ADM_DATE between '2018-04-01 00:00:00' and '2018-04-18 00:00:00' and ip_dischr_sts_cd='' order by ip_adn_to_ward_des, ip_an

SELECT
    a.FN_DOC_DATE,
    a.FN_DOC_TYPE,
    a.FN_DOC_NO,
    b.fn_cd,
    c.fn_desthi,
    sum(b.fn_paid_amt) AS total
FROM FNT_RECEPT_HEAD a
LEFT JOIN
    fnt_recept_detail b ON(a.pb_cmp_cd=b.pb_cmp_cd
    AND a.fn_doc_no=b.fn_doc_no
    AND a.fn_doc_type=b.fn_doc_type)
LEFT JOIN
    fnm_code c ON(b.fn_cd=c.fn_cd)
WHERE a.ip_an='2018000065'
    AND a.fn_doc_type in ('001', '002', '003')
    AND a.pb_cmp_cd='16'
    AND a.fn_pay_sts=''
GROUP BY a.FN_DOC_DATE,
    a.FN_DOC_TYPE,
    a.FN_DOC_NO,
    b.fn_cd,
    c.fn_desthi
    
    
SELECT
    a.FN_DOC_DATE,
    a.FN_DOC_TYPE,
    a.FN_DOC_NO,
    b.fn_cd,
    c.fn_desthi,
    sum(b.fn_paid_amt) AS total
FROM FNT_RECEPT_HEAD a
LEFT JOIN
    fnt_recept_detail b ON(a.pb_cmp_cd=b.pb_cmp_cd
    AND a.fn_doc_no=b.fn_doc_no
    AND a.fn_doc_type=b.fn_doc_type)
LEFT JOIN
    fnm_code c ON(b.fn_cd=c.fn_cd)
WHERE a.ip_an='2018000065'
    AND a.fn_doc_type in ('001', '002', '003')
    AND a.pb_cmp_cd='16'
    AND a.fn_pay_sts=''
GROUP BY a.FN_DOC_DATE,
    a.FN_DOC_TYPE,
    a.FN_DOC_NO,
    b.fn_cd,
    c.fn_desthi
    
select * from v_fin_ip_search_rpt2_1 where ip_cmp_cd ='16' and IP_ADM_DATE between '2018-02-01 00:00:00' and '2018-04-18 00:00:00' and ip_dischr_sts_cd='' order by ip_adn_to_ward_des, ip_an

create view v_fin_recept_ipd
as
SELECT
    a.pb_cmp_cd,
    a.ip_an,
    a.FN_DOC_DATE,
    a.FN_DOC_TYPE,
    a.FN_DOC_NO,
    b.fn_cd,
    c.fn_desthi,
    sum(b.fn_paid_amt) AS total
FROM FNT_RECEPT_HEAD a
LEFT JOIN
    fnt_recept_detail b ON(a.pb_cmp_cd=b.pb_cmp_cd
    AND a.fn_doc_no=b.fn_doc_no
    AND a.fn_doc_type=b.fn_doc_type)
LEFT JOIN
    fnm_code c ON(b.fn_cd=c.fn_cd)
WHERE --a.ip_an='2018000065'
    --AND
    a.fn_doc_type in ('001', '002', '003')
--    AND a.pb_cmp_cd='16'
    AND a.fn_pay_sts=''
GROUP BY a.pb_cmp_cd,
    a.ip_an,
    a.FN_DOC_DATE,
    a.FN_DOC_TYPE,
    a.FN_DOC_NO,
    b.fn_cd,
    c.fn_desthi
    
select * from v_fin_recept_ipd where pb_cmp_cd='16' and ip_an='2018000001'

select * from syscat.views where viewname='V_FIN_RECEPT_IPD';

select * from fnt_ip_keep where pb_cmp_cd='16';

drop view v_fin_detail_ipd;

create view v_fin_detail_ipd
as
SELECT
    a.pb_cmp_cd,
    a.ip_an,
    a.FN_TRN_DATE,
    a.FN_TRN_TIME,
    a.fn_cd,
    b.fn_desthi,
    a.PB_REQ_NO,
    sum(a.FN_AMT) AS total
FROM fnt_ip_keep a
LEFT JOIN
    fnm_code b ON(b.fn_cd=a.fn_cd)
--WHERE
    --a.ip_an='2018000065'
    --AND a.pb_cmp_cd='16'
GROUP BY a.pb_cmp_cd,
    a.ip_an,
    a.FN_TRN_DATE,
    a.FN_TRN_TIME,
    a.fn_cd,
    b.fn_desthi,
    a.PB_REQ_NO

select * from fnt_ip_keep where pb_cmp_cd='16' and ip_an='2015000093' and PB_REQ_NO='2018000472';


select * from v_fin_ip_search_rpt2_1 where ip_cmp_cd ='16'and ip_dischr_sts_cd='' and ip_an='2015000093';


select * from v_fin_detail_ipd where pb_cmp_cd ='16'  and ip_an='2015000093';


select * from ipt_visit where ip_cmp_cd='1' and ip_an='2018001384';

update ipt_visit set ip_dischr_type_cd='A', ip_dischr_sts_cd='B' where ip_cmp_cd='1' and ip_an='2018001384';


select * from v_fin_ip_search_rpt2_3 where ip_cmp_cd ='16' and ip_an='2010000169' and FN_TRN_DATE between '2018-04-01' and '2018-04-20' and ip_dischr_sts_cd='' order by ip_adn_to_ward_des, ip_an


select * from v_fin_ip_search_rpt2_3 where ip_cmp_cd ='16' and ip_an='2010000169' and IP_ADM_DATE between '2018-04-01 00:00:00' and '2018-04-20 00:00:00' and ip_dischr_sts_cd='' order by ip_adn_to_ward_des, ip_an

select * from v_fin_detail_ipd
              where ip_an='2010000169'and pb_cmp_cd='16' order by FN_TRN_DATE
              
select * from syscat.views where viewname='V_FIN_IP_SEARCH_RPT2_1';

select * from syscat.views where viewname='V_FIN_IP_SEARCH_RPT2';

drop view v_fin_ip_search_rpt2_3;

CREATE view v_fin_ip_search_rpt2_3
AS
SELECT
    --IP_ADM_DATE,
    distinct
    ip_cmp_cd,
    ip_an,
    op_hn,
    op_hn_local,
    ptname,
    show_sts,
    --fn_pay,
    --fn_disc_amt,
    --fn_paid_amt,
    --(fn_pay-fn_disc_amt-fn_paid_amt) AS Arrears,
    ip_dischr_sts_cd,
    ip_adn_to_ward_des,
    fn_trn_date
FROM v_fin_ip_search_rpt2_2


select * from fnt_ip_keep

CREATE view v_fin_ip_search_rpt2_2
    (
        IP_ADM_DATE,
        ip_cmp_cd,
        ip_an,
        op_hn,
        op_hn_local,
        ptname,
        show_sts,
        fn_pay,
        fn_disc_amt,
        fn_paid_amt,
        ip_dischr_sts_cd,
        ip_adn_to_ward_des,
        fn_trn_date
    ) AS
SELECT
    a.IP_ADM_DATE,
    a.ip_cmp_cd,
    a.ip_an,
    a.op_hn,
    f.op_hn_local,
    (c.pb_pfx_des||' '||c.op_name||' '||c.op_sname) AS ptname,
    a.show_sts,
    round( (
    CASE
        WHEN sum(g.fn_amt+g.fn_servchr_amt-g.fn_disc_amt) is null
        THEN 0
        ELSE sum(g.fn_amt+g.fn_servchr_amt-g.fn_disc_amt)
    END
    ), 0) AS fn_pay,
    (
    SELECT
        (
        CASE
            WHEN (sum(FNT_RECEPT_DETAIL.fn_disc_amt) is null)
            THEN 0.00
            ELSE sum(FNT_RECEPT_DETAIL.fn_disc_amt)
        END
        )
    FROM fnt_recept_head
    LEFT JOIN
        FNT_RECEPT_DETAIL ON (FNT_RECEPT_DETAIL.pb_cmp_cd=fnt_recept_head.pb_cmp_cd
        AND FNT_RECEPT_DETAIL.fn_doc_type=fnt_recept_head.fn_doc_type
        AND FNT_RECEPT_DETAIL.fn_doc_no=fnt_recept_head.fn_doc_no
        AND fnt_recept_head.fn_pay_sts<>'CANCEL' )
    WHERE fnt_recept_head.PB_CMP_CD=g.PB_CMP_CD
        AND fnt_recept_head.IP_AN=g.ip_an
        AND fnt_recept_head.FN_DOC_TYPE<>'006'
    ) AS fn_disc_amt,
    (
    SELECT
        (
        CASE
            WHEN (sum(FNT_RECEPT_DETAIL.fn_paid_amt) is null)
            THEN 0.00
            ELSE sum(FNT_RECEPT_DETAIL.fn_paid_amt)
        END
        )
    FROM fnt_recept_head
    LEFT JOIN
        FNT_RECEPT_DETAIL ON (FNT_RECEPT_DETAIL.pb_cmp_cd=fnt_recept_head.pb_cmp_cd
        AND FNT_RECEPT_DETAIL.fn_doc_type=fnt_recept_head.fn_doc_type
        AND FNT_RECEPT_DETAIL.fn_doc_no=fnt_recept_head.fn_doc_no
        AND fnt_recept_head.fn_pay_sts<>'CANCEL')
    WHERE fnt_recept_head.PB_CMP_CD=g.PB_CMP_CD
        AND fnt_recept_head.IP_AN=g.ip_an
        AND fnt_recept_head.FN_DOC_TYPE<>'006'
    ) AS fn_paid_amt,
    a.ip_dischr_sts_cd,
    l.ip_ward_des,
    g.fn_trn_date
FROM ipt_visit a
LEFT JOIN
    fnt_ip_keep g ON(g.pb_cmp_cd=a.ip_cmp_cd
    AND g.ip_an=a.ip_an)
LEFT JOIN
    fnt_head_deposit z ON(z.op_hn=a.op_hn
    AND z.ip_an=a.ip_an
    AND a.IP_CMP_CD=z.pb_cmp_cd
    AND z.fn_deposit_sts='')
INNER JOIN
    opm_pt_local f ON (f.pb_cmp_cd=a.ip_cmp_cd
    AND f.op_hn=a.op_hn)
INNER JOIN
    opm_pt c ON(a.op_hn=c.op_hn)
LEFT JOIN
    emm_employee v ON(v.em_cmp_cd=a.ip_att_dr1_cmp_cd
    AND v.em_cd=a.ip_att_dr1 )
LEFT JOIN
    ipm_ward l ON (l.pb_cmp_cd=a.IP_CMP_CD
    AND l.ip_ward_cd=a.IP_ADM_TO_WARD)
GROUP BY a.IP_ADM_DATE,
    a.ip_cmp_cd,
    a.ip_an,
    a.op_hn,
    f.op_hn_local,
    a.op_vt_no,
    a.op_vt_date,
    a.OP_ASGN_DATE,
    a.OP_ASGN_NO,
    c.pb_pfx_des,
    c.op_name,
    c.op_sname,
    g.pb_cmp_cd,
    g.ip_an,
    a.fn_pay_cd,
    a.show_sts,
    a.ip_dischr_sts_cd,
    z.fn_deposit_no,
    v.pb_pfx_des,
    a.ip_adm_to_rm,
    l.ip_ward_des,
    g.fn_trn_date


select distinct IP_CMP_CD, IP_AN, OP_HN, OP_HN_LOCAL, PTNAME, SHOW_STS, IP_DISCHR_STS_CD, IP_ADN_TO_WARD_DES from v_fin_ip_search_rpt2_3 where ip_cmp_cd ='16' and fn_trn_date between '2018-04-01' and '2018-04-20' and ip_dischr_sts_cd='' order by ip_adn_to_ward_des, ip_an

select distinct IP_CMP_CD, IP_AN, OP_HN, OP_HN_LOCAL, PTNAME, SHOW_STS, IP_DISCHR_STS_CD, IP_ADN_TO_WARD_DES from v_fin_ip_search_rpt2_3 where ip_cmp_cd =''16'' and fn_tra_date between ''01-04-2018'' and ''20-04-2018'' and ip_dischr_sts_cd='''' order by ip_adn_to_ward_des, ip_an

select * from v_fin_detail_ipd where ip_an='2013000082' and pb_cmp_cd='16' and FN_TRN_DATE between '2018-04-01' and '2018-04-20' order by FN_TRN_DATE;

select distinct IP_CMP_CD, IP_AN, OP_HN, OP_HN_LOCAL, PTNAME, SHOW_STS, IP_DISCHR_STS_CD, IP_ADN_TO_WARD_DES from v_fin_ip_search_rpt2_3 where ip_cmp_cd ='16' and fn_trn_date between '01-04-2018' and '20-04-2018' and ip_dischr_sts_cd='' order by ip_adn_to_ward_des, ip_an

select * from SDT_BILLTRAN

where invno='2018013606';

select * from SDT_OPSERVICES where invno='2018013606';


select * from syscat.procedures where procname='P_INSERT_BILLTRAN1';


drop procedure p_insert_BILLTRAN2;

create procedure p_insert_BILLTRAN2(in ipb_cmp_cd varchar(20), in ifn_doc_no varchar(20), in ifn_doc_type varchar(20), in iSessionId varchar(20))
LANGUAGE SQL
BEGIN NOT ATOMIC
--   TRAN
     declare charge double default 0;
     declare icd10_check varchar(20) default '';
     declare error varchar(255) default '';
     DECLARE CONTINUE HANDLER FOR SQLEXCEPTION SIGNAL SQLSTATE '22012'
       SET MESSAGE_TEXT=error;
     
     set icd10_check = (select PB_CMP_CD from v_opdx where pb_cmp_cd=ipb_cmp_cd and InvNo=ifn_doc_no and fn_doc_type=ifn_doc_type fetch first 1 rows only);
     if (icd10_check is null or icd10_check='') then
        return -1;
     end if;

     set error = 'SDT_BILLTRAN';
     insert into SDT_BILLTRAN (pb_cmp_cd, hn, op_hn, fn_doc_type,
         op_vt_date, op_vt_no, op_asgn_date, op_asgn_no,
         DTTran, Invno, Amount, TFlag, pid, Name, op_name, op_sname,
         HMAIN, HCODE, PayPlan, ClaimAmt, OtherPayPlan, HIS_SessionId, HN_LOCAL, pfx, fn_doc_datetime)
         select a.PB_CMP_CD, substr(c.op_hn_local, 3, 8), a.OP_HN, a.FN_DOC_TYPE,
                a.OP_VT_DATE, a.OP_VT_NO, a.OP_ASGN_DATE, a.OP_ASGN_NO,
                a.pb_now, a.FN_DOC_NO, sum(f.fn_paid_amt), 'A',
                b.op_id_no, PTNAME(a.OP_HN), b.op_name, b.op_sname,
                g.pb_nsho_id, g.pb_nsho_id, '80',
                NULLIF(sum(f.fn_paid_amt), 0), '0', iSessionId, c.op_hn_local, b.pb_pfx_des, a.pb_now
       from FNT_RECEPT_HEAD a
       left join opm_pt b on (a.OP_HN=b.op_hn)
       left join opm_pt_local c on (a.PB_CMP_CD=c.pb_cmp_cd and a.OP_HN=c.op_hn)
       left join fnt_recept_detail f on (a.PB_CMP_CD=f.pb_cmp_cd and a.fn_doc_no=f.fn_doc_no and a.FN_DOC_TYPE=f.FN_DOC_TYPE)
       left join PBM_CMP g on (a.PB_CMP_CD=g.pb_cmp_cd)
       where a.pb_cmp_cd=ipb_cmp_cd and --a.op_hn=iop_hn and
       a.fn_doc_no=ifn_doc_no and a.fn_doc_type=ifn_doc_type
       group by a.PB_CMP_CD, a.FN_DOC_DATE, a.FN_DOC_NO, a.FN_DOC_TYPE, a.OP_HN,
                a.OP_VT_DATE, a.OP_VT_NO, a.OP_ASGN_DATE, a.OP_ASGN_NO,
                a.FN_DOC_DATE, a.FN_DOC_NO, b.op_id_no, g.pb_nsho_id, c.op_hn_local, b.op_name, b.op_sname, b.pb_pfx_des, a.pb_now;

--   TRAN ITEMS
       set error = 'SDT_BILLITEMS';
       insert into SDT_BILLITEMS (PB_CMP_CD, FN_DOC_TYPE, OP_HN, OP_VT_DATE, OP_VT_NO, OP_ASGN_DATE, OP_ASGN_NO, INVNO,
         SVDATE, BILLMUAD, LCCODE, STDCODE, DESC, QTY, UP, CHARGEAMT, CLAIMUP, CHARGEAMOUNT, SVREFID, CLAIMCAT, HIS_SessionId, PACKSIZE, SIGCODE, SIGTEXT)
       select PB_CMP_CD, FN_DOC_TYPE, OP_HN, OP_VT_DATE, OP_VT_NO, OP_ASGN_DATE, OP_ASGN_NO, INVNO,
         SVDATE, BILLMUAD, coalesce(LCCODE, ''), coalesce(STDCODE, ''), coalesce(DESC, ''), QTY, UP, CHARGEAMT, CLAIMUP, CHARGEAMOUNT, coalesce(SVREFID, ''), CLAIMCAT, iSessionId, coalesce(PACKSIZE, ''), coalesce(SIGCODE, ''), coalesce(SIGTEXT, '')
         from V_ITEMS_SSDATA2_3 where pb_cmp_cd=ipb_cmp_cd and --op_hn=iop_hn and
         INVNO=ifn_doc_no and fn_doc_type=ifn_doc_type;
       -- Dispensing
       
       set error = 'SDT_BillDisp';
       insert into SDT_BillDisp(PB_CMP_CD, FN_DOC_TYPE, OP_HN, OP_VT_DATE, OP_VT_NO, OP_ASGN_DATE,
        OP_ASGN_NO, DISPID, INVNO, PID, PRESCDT, DISPDT, PRESCB, ITEMCNT, CHARGEAMT, CLAIMAMT, PAID, HIS_SessionId)
       select PB_CMP_CD, FN_DOC_TYPE, OP_HN, OP_VT_DATE, OP_VT_NO, OP_ASGN_DATE,
        OP_ASGN_NO, DISPID, INVNO, PID, PRESCDT, DISPDT, coalesce(PRESCB, '0001'), ITEMCNT, coalesce(CHARGEAMT, 0), coalesce(CLAIMAMT, 0), coalesce(PAID, 0), iSessionId
        from v_bill_disp2 a where a.PB_CMP_CD=ipb_cmp_cd
             and a.InvNo=ifn_doc_no
             and a.FN_DOC_TYPE=ifn_doc_type;

       -- Dispensing ITEMS
       set error = 'SDT_BillDispItems';
       insert into SDT_BillDispItems(PB_CMP_CD, FN_DOC_TYPE, OP_HN, OP_VT_DATE, OP_VT_NO, OP_ASGN_DATE, OP_ASGN_NO, INVNO,
       DISPID, PRDCAT, HOSPDRGID, DRGID, PACKSIZE,	SIGCODE, SIGTEXT, QUANTITY, UNITPRICE, CHARGEAMT, HIS_SessionId)
       select PB_CMP_CD, FN_DOC_TYPE, OP_HN, OP_VT_DATE, OP_VT_NO, OP_ASGN_DATE, OP_ASGN_NO, INVNO,
       nullif(coalesce(DISPID, ''), ''), nullif(coalesce(PRDCAT, ''), ''), nullif(coalesce(HOSPDRGID, ''), ''), nullif(coalesce(DRGID, ''), ''),
       nullif(coalesce(PACKSIZE, ''), ''),	nullif(coalesce(SIGCODE, ''), ''), nullif(coalesce(SIGTEXT, ''), ''),
       QUANTITY, UNITPRICE, CHARGEAMT, iSessionId from v_despenseditems1_2
       WHERE PB_CMP_CD=ipb_cmp_cd
           AND FN_DOC_TYPE=ifn_doc_type
           AND INVNO=ifn_doc_no;

       --  OPServices
       set error = 'SDT_OPServices ec';
       insert into SDT_OPServices(PB_CMP_CD, FN_DOC_TYPE, OP_HN, OP_VT_DATE, OP_VT_NO, OP_ASGN_DATE, OP_ASGN_NO, INVNO, SVID, CLASSX, HCODE, PID, CAREACCOUNT, TYPESERV, TYPEIN, TYPEOUT, DTAPPOINT, SVPID, CLINIC, BEGDT, ENDDT, SVCHARGE, CLAIMCAT, OrderId, HIS_SessionId, CODESET)
       select PB_CMP_CD, FN_DOC_TYPE, OP_HN, OP_VT_DATE, OP_VT_NO, OP_ASGN_DATE, OP_ASGN_NO, INVNO, coalesce(SVID, ''), coalesce(CLASS, ''), coalesce(HCODE, ''), coalesce(PID, ''), coalesce(CAREACCOUNT, ''), '', coalesce(TYPEIN, ''), coalesce(TYPEOUT, ''), coalesce(DTAPPOINT, ''), coalesce(SVPID, ''), coalesce(CLINIC, ''), BEGDT, ENDDT, coalesce(SVCHARGE, 0), coalesce(CLAIMCAT, ''), 1, iSessionId, 'TT'
       from v_opservice_ec where pb_cmp_cd=ipb_cmp_cd and InvNo=ifn_doc_no and fn_doc_type=ifn_doc_type;-- fetch first 1 rows only;

       set error = 'SDT_OPServices xr';
                 insert into  SDT_OPServices(PB_CMP_CD, FN_DOC_TYPE, OP_HN, OP_VT_DATE, OP_VT_NO, OP_ASGN_DATE, OP_ASGN_NO, INVNO, SVID, CLASSX, HCODE, PID, CAREACCOUNT, TYPESERV, TYPEIN, TYPEOUT, DTAPPOINT, SVPID, CLINIC, BEGDT, ENDDT, SVCHARGE, CLAIMCAT, OrderId, HIS_SessionId)
                 select PB_CMP_CD, FN_DOC_TYPE, OP_HN, OP_VT_DATE, OP_VT_NO, OP_ASGN_DATE, OP_ASGN_NO, INVNO, coalesce(SVID, ''), coalesce(CLASS, ''), coalesce(HCODE, ''), coalesce(PID, ''), coalesce(CAREACCOUNT, ''), '', coalesce(TYPEIN, ''), coalesce(TYPEOUT, ''), coalesce(DTAPPOINT, ''), coalesce(SVPID, ''), coalesce(CLINIC, ''), BEGDT, ENDDT, coalesce(SVCHARGE, 0), coalesce(CLAIMCAT, ''), 2, iSessionId
                              from v_opservice_xr where pb_cmp_cd=ipb_cmp_cd and InvNo=ifn_doc_no and fn_doc_type=ifn_doc_type;
                              
       set error = 'SDT_OPServices lb';
                 insert into  SDT_OPServices(PB_CMP_CD, FN_DOC_TYPE, OP_HN, OP_VT_DATE, OP_VT_NO, OP_ASGN_DATE, OP_ASGN_NO, INVNO, SVID, CLASSX, HCODE, PID, CAREACCOUNT, TYPESERV, TYPEIN, TYPEOUT, DTAPPOINT, SVPID, CLINIC, BEGDT, ENDDT, SVCHARGE, CLAIMCAT, OrderId, HIS_SessionId)
                 select PB_CMP_CD, FN_DOC_TYPE, OP_HN, OP_VT_DATE, OP_VT_NO, OP_ASGN_DATE, OP_ASGN_NO, INVNO, coalesce(SVID, ''), coalesce(CLASS, ''), coalesce(HCODE, ''), coalesce(PID, ''), coalesce(CAREACCOUNT, ''), '', coalesce(TYPEIN, ''), coalesce(TYPEOUT, ''), coalesce(DTAPPOINT, ''), coalesce(SVPID, ''), coalesce(CLINIC, ''), BEGDT, ENDDT, coalesce(SVCHARGE, 0), coalesce(CLAIMCAT, ''), 3, iSessionId
                              from v_opservice_lb where pb_cmp_cd=ipb_cmp_cd and InvNo=ifn_doc_no and fn_doc_type=ifn_doc_type;
                              
       set error = 'SDT_OPServices or';
                 insert into  SDT_OPServices(PB_CMP_CD, FN_DOC_TYPE, OP_HN, OP_VT_DATE, OP_VT_NO, OP_ASGN_DATE, OP_ASGN_NO, INVNO, SVID, CLASSX, HCODE, PID, CAREACCOUNT, TYPESERV, TYPEIN, TYPEOUT, DTAPPOINT, SVPID, CLINIC, BEGDT, ENDDT, SVCHARGE, CLAIMCAT, OrderId, HIS_SessionId)
                 select PB_CMP_CD, FN_DOC_TYPE, OP_HN, OP_VT_DATE, OP_VT_NO, OP_ASGN_DATE, OP_ASGN_NO, INVNO, coalesce(SVID, ''), coalesce(CLASS, ''), coalesce(HCODE, ''), coalesce(PID, ''), coalesce(CAREACCOUNT, ''), '', coalesce(TYPEIN, ''), coalesce(TYPEOUT, ''), coalesce(DTAPPOINT, ''), coalesce(SVPID, ''), coalesce(CLINIC, ''), BEGDT, ENDDT, coalesce(SVCHARGE, 0), coalesce(CLAIMCAT, ''), 4, iSessionId
                              from v_opservice_or1 where pb_cmp_cd=ipb_cmp_cd and InvNo=ifn_doc_no and fn_doc_type=ifn_doc_type;

       set error = 'SDT_OPDx 10';
       insert into SDT_OPDx(PB_CMP_CD, FN_DOC_TYPE, OP_HN, OP_VT_DATE, OP_VT_NO, OP_ASGN_DATE, OP_ASGN_NO, INVNO, CLASSX, SL, SVID, CODESET, CODE, DESC, HIS_SessionId)
       select PB_CMP_CD, FN_DOC_TYPE, OP_HN, OP_VT_DATE, OP_VT_NO, OP_ASGN_DATE, OP_ASGN_NO, INVNO, coalesce(CLASS, ''), ROW_NUMBER() OVER () as ls, coalesce(SVID, ''), 'IT', coalesce(CODE, ''), coalesce(DESC, ''), iSessionId
                              from v_opdx where pb_cmp_cd=ipb_cmp_cd and InvNo=ifn_doc_no and fn_doc_type=ifn_doc_type;

       set error = 'SDT_OPDx 9';
       insert into SDT_OPDx(PB_CMP_CD, FN_DOC_TYPE, OP_HN, OP_VT_DATE, OP_VT_NO, OP_ASGN_DATE, OP_ASGN_NO, INVNO, CLASSX, SL, SVID, CODESET, CODE, DESC, HIS_SessionId)
       select PB_CMP_CD, FN_DOC_TYPE, OP_HN, OP_VT_DATE, OP_VT_NO, OP_ASGN_DATE, OP_ASGN_NO, INVNO, coalesce(CLASS, ''), ROW_NUMBER() OVER () as ls, coalesce(SVID, ''), 'IN', coalesce(CODE, ''), coalesce(DESC, ''), iSessionId
                                            from v_opdx_or where pb_cmp_cd=ipb_cmp_cd and InvNo=ifn_doc_no and fn_doc_type=ifn_doc_type;

end

select PB_CMP_CD from v_opdx where pb_cmp_cd='1' and InvNo='2018034780' and fn_doc_type='003' fetch first 1 rows only;

insert into SDT_BILLTRAN (pb_cmp_cd, hn, op_hn, fn_doc_type,
         op_vt_date, op_vt_no, op_asgn_date, op_asgn_no,
         DTTran, Invno, Amount, TFlag, pid, Name, op_name, op_sname,
         HMAIN, HCODE, PayPlan, ClaimAmt, OtherPayPlan, HIS_SessionId, HN_LOCAL, pfx, fn_doc_datetime)
select a.PB_CMP_CD, substr(c.op_hn_local, 3, 8), a.OP_HN, a.FN_DOC_TYPE,
                a.OP_VT_DATE, a.OP_VT_NO, a.OP_ASGN_DATE, a.OP_ASGN_NO,
                a.pb_now, a.FN_DOC_NO, sum(f.fn_paid_amt), 'A',
                b.op_id_no, PTNAME(a.OP_HN), b.op_name, b.op_sname,
                g.pb_nsho_id, g.pb_nsho_id, '80',
                sum(f.fn_paid_amt), '0', 'xxx',
                c.op_hn_local, b.pb_pfx_des, a.pb_now
       from FNT_RECEPT_HEAD a
       left join opm_pt b on (a.OP_HN=b.op_hn)
       left join opm_pt_local c on (a.PB_CMP_CD=c.pb_cmp_cd and a.OP_HN=c.op_hn)
       left join fnt_recept_detail f on (a.PB_CMP_CD=f.pb_cmp_cd and a.fn_doc_no=f.fn_doc_no and a.FN_DOC_TYPE=f.FN_DOC_TYPE)
       left join PBM_CMP g on (a.PB_CMP_CD=g.pb_cmp_cd)
       where a.pb_cmp_cd='1' and --a.op_hn=iop_hn and
       a.fn_doc_no='2018034780' and a.fn_doc_type='003'
       group by a.PB_CMP_CD, a.FN_DOC_DATE, a.FN_DOC_NO, a.FN_DOC_TYPE, a.OP_HN,
                a.OP_VT_DATE, a.OP_VT_NO, a.OP_ASGN_DATE, a.OP_ASGN_NO,
                a.FN_DOC_DATE, a.FN_DOC_NO, b.op_id_no, g.pb_nsho_id, c.op_hn_local, b.op_name, b.op_sname, b.pb_pfx_des, a.pb_now;

insert into SDT_BILLITEMS (PB_CMP_CD, FN_DOC_TYPE, OP_HN, OP_VT_DATE, OP_VT_NO, OP_ASGN_DATE, OP_ASGN_NO, INVNO,
         SVDATE, BILLMUAD, LCCODE, STDCODE, DESC, QTY, UP, CHARGEAMT, CLAIMUP, CHARGEAMOUNT, SVREFID, CLAIMCAT, HIS_SessionId, PACKSIZE, SIGCODE, SIGTEXT)
select PB_CMP_CD, FN_DOC_TYPE, OP_HN, OP_VT_DATE, OP_VT_NO, OP_ASGN_DATE, OP_ASGN_NO, INVNO,
         SVDATE, BILLMUAD, coalesce(LCCODE, ''), coalesce(STDCODE, ''), coalesce(DESC, ''), QTY, UP, CHARGEAMT, CLAIMUP, CHARGEAMOUNT, coalesce(SVREFID, ''), CLAIMCAT, 'xxx',
         coalesce(PACKSIZE, ''), coalesce(SIGCODE, ''), coalesce(SIGTEXT, '')
         from V_ITEMS_SSDATA2_3 where pb_cmp_cd='1' and --op_hn=iop_hn and
         INVNO='2018034780' and fn_doc_type='003';
         
insert into SDT_BillDisp(PB_CMP_CD, FN_DOC_TYPE, OP_HN, OP_VT_DATE, OP_VT_NO, OP_ASGN_DATE,
        OP_ASGN_NO, DISPID, INVNO, PID, PRESCDT, DISPDT, PRESCB, ITEMCNT, CHARGEAMT, CLAIMAMT, PAID, HIS_SessionId)
       select PB_CMP_CD, FN_DOC_TYPE, OP_HN, OP_VT_DATE, OP_VT_NO, OP_ASGN_DATE,
        OP_ASGN_NO, DISPID, INVNO, PID, PRESCDT, DISPDT, coalesce(PRESCB, '0001'), ITEMCNT, coalesce(CHARGEAMT, 0), coalesce(CLAIMAMT, 0), coalesce(PAID, 0), 'xxx'
        from v_bill_disp2 a where a.PB_CMP_CD='1'
             and a.InvNo='2018034780'
             and a.FN_DOC_TYPE='003';
             
             
insert into SDT_BillDispItems(PB_CMP_CD, FN_DOC_TYPE, OP_HN, OP_VT_DATE, OP_VT_NO, OP_ASGN_DATE, OP_ASGN_NO, INVNO,
       DISPID, PRDCAT, HOSPDRGID, DRGID, PACKSIZE,	SIGCODE, SIGTEXT, QUANTITY, UNITPRICE, CHARGEAMT, HIS_SessionId)
       select PB_CMP_CD, FN_DOC_TYPE, OP_HN, OP_VT_DATE, OP_VT_NO, OP_ASGN_DATE, OP_ASGN_NO, INVNO,
       DISPID, PRDCAT, HOSPDRGID, DRGID, coalesce(PACKSIZE, ''),	coalesce(SIGCODE, ''), coalesce(SIGTEXT, ''), QUANTITY, UNITPRICE, CHARGEAMT, 'xxx' from v_despenseditems1_2
       WHERE PB_CMP_CD='1'
           AND FN_DOC_TYPE='2018034780'
           AND INVNO='003';
           
insert into SDT_OPServices(PB_CMP_CD, FN_DOC_TYPE, OP_HN, OP_VT_DATE, OP_VT_NO, OP_ASGN_DATE, OP_ASGN_NO, INVNO, SVID, CLASSX, HCODE, PID, CAREACCOUNT, TYPESERV, TYPEIN, TYPEOUT, DTAPPOINT, SVPID, CLINIC, BEGDT, ENDDT, SVCHARGE, CLAIMCAT, OrderId, HIS_SessionId, CODESET)
       select PB_CMP_CD, FN_DOC_TYPE, OP_HN, OP_VT_DATE, OP_VT_NO, OP_ASGN_DATE, OP_ASGN_NO, INVNO, coalesce(SVID, ''), coalesce(CLASS, ''), coalesce(HCODE, ''), coalesce(PID, ''), coalesce(CAREACCOUNT, ''), '', coalesce(TYPEIN, ''), coalesce(TYPEOUT, ''), coalesce(DTAPPOINT, ''), coalesce(SVPID, ''), coalesce(CLINIC, ''), BEGDT, ENDDT, coalesce(SVCHARGE, 0), coalesce(CLAIMCAT, ''), 1, 'xxx', 'TT'
       from v_opservice_ec where pb_cmp_cd='1' and InvNo='2018034780' and fn_doc_type='003';-- fetch first 1 rows only;
         
         
insert into  SDT_OPServices(PB_CMP_CD, FN_DOC_TYPE, OP_HN, OP_VT_DATE, OP_VT_NO, OP_ASGN_DATE, OP_ASGN_NO, INVNO, SVID, CLASSX, HCODE, PID, CAREACCOUNT, TYPESERV, TYPEIN, TYPEOUT, DTAPPOINT, SVPID, CLINIC, BEGDT, ENDDT, SVCHARGE, CLAIMCAT, OrderId, HIS_SessionId)
                 select PB_CMP_CD, FN_DOC_TYPE, OP_HN, OP_VT_DATE, OP_VT_NO, OP_ASGN_DATE, OP_ASGN_NO, INVNO, coalesce(SVID, ''), coalesce(CLASS, ''), coalesce(HCODE, ''), coalesce(PID, ''), coalesce(CAREACCOUNT, ''), '', coalesce(TYPEIN, ''), coalesce(TYPEOUT, ''), coalesce(DTAPPOINT, ''), coalesce(SVPID, ''), coalesce(CLINIC, ''), BEGDT, ENDDT, coalesce(SVCHARGE, 0), coalesce(CLAIMCAT, ''), 2, 'xxx'
                              from v_opservice_xr where pb_cmp_cd='1' and InvNo='2018034780' and fn_doc_type='003';-- fetch first 1 rows only;

                 insert into  SDT_OPServices(PB_CMP_CD, FN_DOC_TYPE, OP_HN, OP_VT_DATE, OP_VT_NO, OP_ASGN_DATE, OP_ASGN_NO, INVNO, SVID, CLASSX, HCODE, PID, CAREACCOUNT, TYPESERV, TYPEIN, TYPEOUT, DTAPPOINT, SVPID, CLINIC, BEGDT, ENDDT, SVCHARGE, CLAIMCAT, OrderId, HIS_SessionId)
                 select PB_CMP_CD, FN_DOC_TYPE, OP_HN, OP_VT_DATE, OP_VT_NO, OP_ASGN_DATE, OP_ASGN_NO, INVNO, coalesce(SVID, ''), coalesce(CLASS, ''), coalesce(HCODE, ''), coalesce(PID, ''), coalesce(CAREACCOUNT, ''), '', coalesce(TYPEIN, ''), coalesce(TYPEOUT, ''), coalesce(DTAPPOINT, ''), coalesce(SVPID, ''), coalesce(CLINIC, ''), BEGDT, ENDDT, coalesce(SVCHARGE, 0), coalesce(CLAIMCAT, ''), 3, 'xxx'
                              from v_opservice_lb where pb_cmp_cd='1' and InvNo='2018034780' and fn_doc_type='003';-- fetch first 1 rows only;

                 insert into  SDT_OPServices(PB_CMP_CD, FN_DOC_TYPE, OP_HN, OP_VT_DATE, OP_VT_NO, OP_ASGN_DATE, OP_ASGN_NO, INVNO, SVID, CLASSX, HCODE, PID, CAREACCOUNT, TYPESERV, TYPEIN, TYPEOUT, DTAPPOINT, SVPID, CLINIC, BEGDT, ENDDT, SVCHARGE, CLAIMCAT, OrderId, HIS_SessionId)
                 select PB_CMP_CD, FN_DOC_TYPE, OP_HN, OP_VT_DATE, OP_VT_NO, OP_ASGN_DATE, OP_ASGN_NO, INVNO, coalesce(SVID, ''), coalesce(CLASS, ''), coalesce(HCODE, ''), coalesce(PID, ''), coalesce(CAREACCOUNT, ''), '', coalesce(TYPEIN, ''), coalesce(TYPEOUT, ''), coalesce(DTAPPOINT, ''), coalesce(SVPID, ''), coalesce(CLINIC, ''), BEGDT, ENDDT, coalesce(SVCHARGE, 0), coalesce(CLAIMCAT, ''), 4, 'xxx'
                              from v_opservice_or1 where pb_cmp_cd='1' and InvNo='2018034780' and fn_doc_type='003';-- fetch first 1 rows only;
                              
 insert into SDT_OPDx(PB_CMP_CD, FN_DOC_TYPE, OP_HN, OP_VT_DATE, OP_VT_NO, OP_ASGN_DATE, OP_ASGN_NO, INVNO, CLASSX, SL, SVID, CODESET, CODE, DESC, HIS_SessionId)
       --select PB_CMP_CD, FN_DOC_TYPE, OP_HN, OP_VT_DATE, OP_VT_NO, OP_ASGN_DATE, OP_ASGN_NO, INVNO, coalesce(CLASS, ''), ROW_NUMBER() OVER () as ls, coalesce(SVID, ''), coalesce(CODESET, ''), coalesce(CODE, ''), coalesce(DESC, ''), iSessionId
       select PB_CMP_CD, FN_DOC_TYPE, OP_HN, OP_VT_DATE, OP_VT_NO, OP_ASGN_DATE, OP_ASGN_NO, INVNO, coalesce(CLASS, ''), ROW_NUMBER() OVER () as ls, coalesce(SVID, ''), 'IT', coalesce(CODE, ''), coalesce(DESC, ''), 'xxx'
                              from v_opdx where pb_cmp_cd='1' and InvNo='2018034780' and fn_doc_type='003';-- fetch first 1 rows only;
       --set error = 'SDT_OPDx 10';
       insert into SDT_OPDx(PB_CMP_CD, FN_DOC_TYPE, OP_HN, OP_VT_DATE, OP_VT_NO, OP_ASGN_DATE, OP_ASGN_NO, INVNO, CLASSX, SL, SVID, CODESET, CODE, DESC, HIS_SessionId)
       select PB_CMP_CD, FN_DOC_TYPE, OP_HN, OP_VT_DATE, OP_VT_NO, OP_ASGN_DATE, OP_ASGN_NO, INVNO, coalesce(CLASS, ''), ROW_NUMBER() OVER () as ls, coalesce(SVID, ''), 'IN', coalesce(CODE, ''), coalesce(DESC, ''), 'xxx'
                                            from v_opdx_or where pb_cmp_cd='1' and InvNo='2018034780' and fn_doc_type='003';-- fetch first 1 rows only;
         
 select PB_CMP_CD, FN_DOC_TYPE, OP_HN, OP_VT_DATE, OP_VT_NO, OP_ASGN_DATE, OP_ASGN_NO, INVNO, coalesce(SVID, ''), coalesce(CLASS, ''), coalesce(HCODE, ''), coalesce(PID, ''), coalesce(CAREACCOUNT, ''), '', coalesce(TYPEIN, ''), coalesce(TYPEOUT, ''), coalesce(DTAPPOINT, ''), coalesce(SVPID, ''), coalesce(CLINIC, ''), BEGDT, ENDDT, coalesce(SVCHARGE, 0), coalesce(CLAIMCAT, ''), 1, --iSessionId,
 'TT'
       from v_opservice_ec where pb_cmp_cd='1' and InvNo='2018034863' and fn_doc_type='003';-- fetch first 1 rows only;

select PB_CMP_CD, FN_DOC_TYPE, OP_HN, OP_VT_DATE, OP_VT_NO, OP_ASGN_DATE, OP_ASGN_NO, INVNO, coalesce(SVID, ''), coalesce(CLASS, ''), coalesce(HCODE, ''), coalesce(PID, ''), coalesce(CAREACCOUNT, ''), '', coalesce(TYPEIN, ''), coalesce(TYPEOUT, ''), coalesce(DTAPPOINT, ''), coalesce(SVPID, ''), coalesce(CLINIC, ''), BEGDT, ENDDT, coalesce(SVCHARGE, 0), coalesce(CLAIMCAT, ''), 2 --iSessionId
                              from v_opservice_xr where pb_cmp_cd='1' and InvNo='2018034863' and fn_doc_type='003';-- fetch first 1 rows only;
                              
select PB_CMP_CD, FN_DOC_TYPE, OP_HN, OP_VT_DATE, OP_VT_NO, OP_ASGN_DATE, OP_ASGN_NO, INVNO, coalesce(SVID, ''), coalesce(CLASS, ''), coalesce(HCODE, ''), coalesce(PID, ''), coalesce(CAREACCOUNT, ''), '', coalesce(TYPEIN, ''), coalesce(TYPEOUT, ''), coalesce(DTAPPOINT, ''), coalesce(SVPID, ''), coalesce(CLINIC, ''), BEGDT, ENDDT, coalesce(SVCHARGE, 0), coalesce(CLAIMCAT, ''), 3 --, iSessionId
                              from v_opservice_lb where pb_cmp_cd='1' and InvNo='2018034863' and fn_doc_type='003';-- fetch first 1 rows only;
                              
select PB_CMP_CD, FN_DOC_TYPE, OP_HN, OP_VT_DATE, OP_VT_NO, OP_ASGN_DATE, OP_ASGN_NO, INVNO, coalesce(SVID, ''), coalesce(CLASS, ''), coalesce(HCODE, ''), coalesce(PID, ''), coalesce(CAREACCOUNT, ''), '', coalesce(TYPEIN, ''), coalesce(TYPEOUT, ''), coalesce(DTAPPOINT, ''), coalesce(SVPID, ''), coalesce(CLINIC, ''), BEGDT, ENDDT, coalesce(SVCHARGE, 0), coalesce(CLAIMCAT, ''), 4--, iSessionId
                              from v_opservice_or1 where pb_cmp_cd='1' and InvNo='2018034863' and fn_doc_type='003';-- fetch first 1 rows only;
                              
select PB_CMP_CD, FN_DOC_TYPE, OP_HN, OP_VT_DATE, OP_VT_NO, OP_ASGN_DATE, OP_ASGN_NO, INVNO, coalesce(CLASS, ''), ROW_NUMBER() OVER () as ls, coalesce(SVID, ''), 'IT', coalesce(CODE, ''), coalesce(DESC, '')--, iSessionId
                              from v_opdx where pb_cmp_cd='1' and InvNo='2018034863' and fn_doc_type='003';-- fetch first 1 rows only;
                              
select PB_CMP_CD, FN_DOC_TYPE, OP_HN, OP_VT_DATE, OP_VT_NO, OP_ASGN_DATE, OP_ASGN_NO, INVNO, coalesce(CLASS, ''), ROW_NUMBER() OVER () as ls, coalesce(SVID, ''), 'IN', coalesce(CODE, ''), coalesce(DESC, '')--, iSessionId
                                            from v_opdx_or where pb_cmp_cd='1' and InvNo='2018034863' and fn_doc_type='003';-- fetch first 1 rows only;


select PB_CMP_CD from v_opdx where pb_cmp_cd='1' and InvNo='2018035426' and fn_doc_type='003' fetch first 1 rows only;

select * from SDT_BILLDISPITEMS

select * from SDT_BILLTRAN

select * from syscat.tables where tableid=1061;


select * from SDT_BILLDISPITEMS where

 select PB_CMP_CD, FN_DOC_TYPE, OP_HN, OP_VT_DATE, OP_VT_NO, OP_ASGN_DATE, OP_ASGN_NO, INVNO,
       DISPID, PRDCAT, HOSPDRGID, DRGID, PACKSIZE,	SIGCODE, SIGTEXT, QUANTITY, UNITPRICE, CHARGEAMT --, iSessionId
       from v_despenseditems1_2
       WHERE PB_CMP_CD='1'
           AND FN_DOC_TYPE='003'
           AND INVNO='2018033613';
           
call p_insert_BILLTRAN1('1', '2018034780', '003', '2018000066');

call p_insert_BILLTRAN2('1', '2018034780', '003', '2018000066');

insert into SDT_BillDispItems(PB_CMP_CD, FN_DOC_TYPE, OP_HN, OP_VT_DATE, OP_VT_NO, OP_ASGN_DATE, OP_ASGN_NO, INVNO,
       DISPID, PRDCAT, HOSPDRGID, DRGID, PACKSIZE,	SIGCODE, SIGTEXT, QUANTITY, UNITPRICE, CHARGEAMT, HIS_SessionId)
       select PB_CMP_CD, FN_DOC_TYPE, OP_HN, OP_VT_DATE, OP_VT_NO, OP_ASGN_DATE, OP_ASGN_NO, INVNO,
       DISPID, PRDCAT, HOSPDRGID, DRGID, coalesce(PACKSIZE, ''),	coalesce(SIGCODE, ''), coalesce(SIGTEXT, ''), QUANTITY, UNITPRICE, CHARGEAMT, 'xxx' from v_despenseditems1_2
       WHERE PB_CMP_CD='1'
           AND FN_DOC_TYPE='003'
           AND INVNO='2018034780';
           
select * from syscat.views where viewname= 'V_DESPENSEDITEMS1_2';

drop view v_despenseditems1_2;

create view v_despenseditems1_2
as
SELECT
    PB_CMP_CD,
    FN_DOC_TYPE,
    OP_HN,
    op_hn_local,
    OP_VT_DATE,
    OP_VT_NO,
    OP_ASGN_DATE,
    OP_ASGN_NO,
    INVNO,
    SVDATE,
    BILLMUAD,
    PHAR,
    DISPID,
    PRDCAT,
    HOSPDRGID,
    DRGID,
    (select PH_UNIT_DES from PHT_ODREQ where pb_cmp_cd=a.pb_cmp_cd and ph_doc_type='PAYOPD' and ph_doc_no=a.DISPID and ph_drug_cd=a.HOSPDRGID) as Packsize,
    (select PH_DIR_CD from PHT_ODREQ where pb_cmp_cd=a.pb_cmp_cd and ph_doc_type='PAYOPD' and ph_doc_no=a.DISPID and ph_drug_cd=a.HOSPDRGID) as sigCode,
    (select PH_DIR_DES from PHT_ODREQ where pb_cmp_cd=a.pb_cmp_cd and ph_doc_type='PAYOPD' and ph_doc_no=a.DISPID and ph_drug_cd=a.HOSPDRGID) as sigText,
    QUANTITY,
    UNITPRICE,
    CHARGEAMT
FROM v_despenseditems_2 a
where a.phar<>''

select * from syscat.views where viewname= 'V_DESPENSEDITEMS_2';

drop view v_despenseditems_2;

create view v_despenseditems_2
as
SELECT
    a.pb_cmp_cd,
    a.FN_DOC_TYPE,
    a.op_hn,
    s.op_hn_local,
    a.OP_VT_DATE,
    a.OP_VT_NO,
    a.op_asgn_date,
    a.op_asgn_no,
    a.FN_DOC_NO as InvNo,
    f.fn_trn_date as SVDate,
    g.fn_expssdataxml_cd as BillMuad,
    --(case f.pb_req_cd when '' then (select LCCODE from fnm_code_xml where fn_Type='S' and FN_CODE=f.fn_cd) else f.pb_req_cd end) as LCCODE,
--    f_bill_item_61(f.pb_cmp_cd, f.pb_modu_cd, f.pb_req_type, f.pb_req_no, f.pb_req_cd, f.fn_cd) AS STDCode,
--    f_bill_item_des61(f.pb_cmp_cd, f.pb_modu_cd, f.pb_req_type, f.pb_req_no, f.pb_req_cd, f.fn_cd) AS desc,
--    (b.fn_pay/(f.fn_amt/(case f.pb_req_qty when 0 then 1 else f.pb_req_qty end))) qty,
--    (f.fn_amt/(case f.pb_req_qty when 0 then 1 else f.pb_req_qty end)) as up,
--    f.fn_amt as ChargeAmt,
--    (f.fn_amt/(case f.pb_req_qty when 0 then 1 else f.pb_req_qty end)) as ClaimUp,
--    b.fn_pay as ChargeAmount,
    --(case f.fn_cd when '110103' then '1'
--                  when '110301' then '1'
--                  when '110101' then '1'
--                  when '110102' then '1'
--                  when '110104' then '1'
--                  when '110106' then '1'
--                  when '110107' then '1'
--                  when '110108' then '1'
--                  else '' end) as PHAR,
     f_phar_enable(f.fn_cd) as PHAR,
--    'OP1' as ClaimCat,
    f.pb_req_no as DispId,
    '1' as PrdCat,
     (case f.pb_req_cd when '' then (select LCCODE from fnm_code_xml where fn_Type='S' and FN_CODE=f.fn_cd) else f.pb_req_cd end) as Hospdrgid,
     f_bill_item_61_1(f.pb_cmp_cd, f.pb_modu_cd, f.pb_req_type, f.pb_req_no, f.pb_req_cd, f.fn_cd) AS DrgID,
     --'' as dfsCode,
     --'' as dfsText,
     (b.fn_pay/(f.fn_amt/(case f.pb_req_qty when 0 then 1 else f.pb_req_qty end))) as Quantity,
     (f.fn_amt/(case f.pb_req_qty when 0 then 1 else f.pb_req_qty end)) as UnitPrice,
     b.fn_pay as ChargeAmt
--     (select PH_DIR_CD from PHT_ODREQ where pb_cmp_cd=a.pb_cmp_cd and ph_doc_type='PAYOPD' and ph_doc_no=f.pb_req_no) as sigCode,
--     (select PH_DIR_DES from PHT_ODREQ where pb_cmp_cd=a.pb_cmp_cd and ph_doc_type='PAYOPD' and ph_doc_no=f.pb_req_no) as sigText,
FROM FNT_RECEPT_HEAD a
LEFT JOIN
    FNT_RECEPT_DETAIL_opd b ON(a.PB_CMP_CD=b.pb_cmp_cd
    AND a.FN_DOC_NO=b.FN_DOC_NO
    AND a.FN_DOC_TYPE=b.FN_DOC_TYPE)
LEFT JOIN
    fnm_pay c ON(c.fn_pay_cd=a.fn_pay_cd)
LEFT JOIN
    FNT_OP_KEEP f ON(f.recno=b.ref_rec_no)
LEFT JOIN
    fnm_code g ON(g.fn_cd=b.fn_cd)
LEFT JOIN
    opm_pt h ON(h.op_hn=a.op_hn)
LEFT JOIN
    opm_pt_local s ON(s.op_hn=a.op_hn
    AND s.pb_cmp_cd=a.pb_cmp_cd)
LEFT JOIN
    OPT_ASSIGN x ON(x.pb_cmp_cd=a.pb_cmp_cd
    AND x.op_hn=a.op_hn
    AND x.op_vt_date=a.op_vt_date
    AND x.op_vt_no=a.op_vt_no
    AND x.op_asgn_date=a.op_asgn_date
    AND x.op_asgn_no=a.op_asgn_no)
WHERE
    a.fn_pay_sts=''
    and f.fn_amt<>0


select * from  FNT_RECEPT_HEAD where pb_cmp_cd='1' and fn_doc_no='2018034780' and fn_doc_type='003';

select * from FNT_OP_KEEP where pb_cmp_cd='1' and op_hn='2008025135' and op_vt_date='2018-2-8';

select * from v_despenseditems_3 where  PB_CMP_CD='1'
    and  invno='2018034780'
    and  FN_DOC_TYPE='003'

create view v_despenseditems_2
as

SELECT
    a.pb_cmp_cd,
    a.FN_DOC_TYPE,
    a.op_hn,
    s.op_hn_local,
    a.OP_VT_DATE,
    a.OP_VT_NO,
    a.op_asgn_date,
    a.op_asgn_no,
    a.FN_DOC_NO as InvNo,
    f.fn_trn_date as SVDate,
    g.fn_expssdataxml_cd as BillMuad,
    --(case f.pb_req_cd when '' then (select LCCODE from fnm_code_xml where fn_Type='S' and FN_CODE=f.fn_cd) else f.pb_req_cd end) as LCCODE,
--    f_bill_item_61(f.pb_cmp_cd, f.pb_modu_cd, f.pb_req_type, f.pb_req_no, f.pb_req_cd, f.fn_cd) AS STDCode,
--    f_bill_item_des61(f.pb_cmp_cd, f.pb_modu_cd, f.pb_req_type, f.pb_req_no, f.pb_req_cd, f.fn_cd) AS desc,
--    (b.fn_pay/(f.fn_amt/(case f.pb_req_qty when 0 then 1 else f.pb_req_qty end))) qty,
--    (f.fn_amt/(case f.pb_req_qty when 0 then 1 else f.pb_req_qty end)) as up,
--    f.fn_amt as ChargeAmt,
--    (f.fn_amt/(case f.pb_req_qty when 0 then 1 else f.pb_req_qty end)) as ClaimUp,
--    b.fn_pay as ChargeAmount,
    --(case f.fn_cd when '110103' then '1'
--                  when '110301' then '1'
--                  when '110101' then '1'
--                  when '110102' then '1'
--                  when '110104' then '1'
--                  when '110106' then '1'
--                  when '110107' then '1'
--                  when '110108' then '1'
--                  else '' end) as PHAR,
     f_phar_enable(f.fn_cd) as PHAR,
--    'OP1' as ClaimCat,
    f.pb_req_no as DispId,
    '1' as PrdCat,
     (case f.pb_req_cd when '' then (select LCCODE from fnm_code_xml where fn_Type='S' and FN_CODE=f.fn_cd) else f.pb_req_cd end) as Hospdrgid,
     f_bill_item_61_1(f.pb_cmp_cd, f.pb_modu_cd, f.pb_req_type, f.pb_req_no, f.pb_req_cd, f.fn_cd) AS DrgID,
     --'' as dfsCode,
     --'' as dfsText,
    -- f.fn_amt,
    -- (f.fn_amt/nullif((case f.pb_req_qty when 0 then 1 else f.pb_req_qty end), 1))  as Quantity,
    case f.fn_amt
    (b.fn_pay/(f.fn_amt/nullif((case f.pb_req_qty when 0 then 1 else f.pb_req_qty end), 1))) as Quantity,
    (f.fn_amt/nullif(case f.pb_req_qty when 0 then 1 else f.pb_req_qty end, 1)) as UnitPrice,
     b.fn_pay as ChargeAmt
--     (select PH_DIR_CD from PHT_ODREQ where pb_cmp_cd=a.pb_cmp_cd and ph_doc_type='PAYOPD' and ph_doc_no=f.pb_req_no) as sigCode,
--     (select PH_DIR_DES from PHT_ODREQ where pb_cmp_cd=a.pb_cmp_cd and ph_doc_type='PAYOPD' and ph_doc_no=f.pb_req_no) as sigText,
FROM FNT_RECEPT_HEAD a
LEFT JOIN
    FNT_RECEPT_DETAIL_opd b ON(a.PB_CMP_CD=b.pb_cmp_cd
    AND a.FN_DOC_NO=b.FN_DOC_NO
    AND a.FN_DOC_TYPE=b.FN_DOC_TYPE)
LEFT JOIN
    fnm_pay c ON(c.fn_pay_cd=a.fn_pay_cd)
LEFT JOIN
    FNT_OP_KEEP f ON(f.recno=b.ref_rec_no)
LEFT JOIN
    fnm_code g ON(g.fn_cd=b.fn_cd)
LEFT JOIN
    opm_pt h ON(h.op_hn=a.op_hn)
LEFT JOIN
    opm_pt_local s ON(s.op_hn=a.op_hn
    AND s.pb_cmp_cd=a.pb_cmp_cd)
LEFT JOIN
    OPT_ASSIGN x ON(x.pb_cmp_cd=a.pb_cmp_cd
    AND x.op_hn=a.op_hn
    AND x.op_vt_date=a.op_vt_date
    AND x.op_vt_no=a.op_vt_no
    AND x.op_asgn_date=a.op_asgn_date
    AND x.op_asgn_no=a.op_asgn_no)
WHERE
    a.fn_pay_sts=''
    and  a.PB_CMP_CD='1'
    and  a.FN_DOC_NO='2018034780'
    and  a.FN_DOC_TYPE='003'


select PB_CMP_CD, FN_DOC_TYPE, OP_HN, OP_VT_DATE, OP_VT_NO, OP_ASGN_DATE, OP_ASGN_NO, INVNO,
       DISPID, PRDCAT, HOSPDRGID, DRGID, coalesce(PACKSIZE, ''),	coalesce(SIGCODE, ''), coalesce(SIGTEXT, ''), QUANTITY, UNITPRICE, CHARGEAMT --, iSessionId
       from v_despenseditems1_2
       WHERE PB_CMP_CD='1'
           AND FN_DOC_TYPE='003'
           AND INVNO='2018005492';
           
call p_insert_BILLTRAN1('1', '2018000040', '003', '2018000070');

--set error = 'SDT_BillDispItems';
       insert into SDT_BillDispItems(PB_CMP_CD, FN_DOC_TYPE, OP_HN, OP_VT_DATE, OP_VT_NO, OP_ASGN_DATE, OP_ASGN_NO, INVNO,
       DISPID, PRDCAT, HOSPDRGID, DRGID, PACKSIZE,	SIGCODE, SIGTEXT, QUANTITY, UNITPRICE, CHARGEAMT, HIS_SessionId)
       
       select PB_CMP_CD, FN_DOC_TYPE, OP_HN, OP_VT_DATE, OP_VT_NO, OP_ASGN_DATE, OP_ASGN_NO, INVNO,
       coalesce(DISPID, ''), coalesce(PRDCAT, ''), coalesce(HOSPDRGID, ''), coalesce(DRGID, ''), coalesce(PACKSIZE, ''),
       coalesce(SIGCODE, ''), coalesce(SIGTEXT, ''), QUANTITY, UNITPRICE, CHARGEAMT from v_despenseditems1_2
       WHERE PB_CMP_CD='1'
           AND FN_DOC_TYPE='003'
           AND INVNO='2018000040';
           
select * from syscat.views where viewname='V_DESPENSEDITEMS1_2';

select * from syscat.views where viewname='V_DESPENSEDITEMS_2';

create view v_despenseditems1_2
as
SELECT
    PB_CMP_CD,
    FN_DOC_TYPE,
    OP_HN,
    op_hn_local,
    OP_VT_DATE,
    OP_VT_NO,
    OP_ASGN_DATE,
    OP_ASGN_NO,
    INVNO,
    SVDATE,
    BILLMUAD,
    PHAR,
    DISPID,
    PRDCAT,
    HOSPDRGID,
    DRGID,
    (select PH_UNIT_DES from PHT_ODREQ where pb_cmp_cd=a.pb_cmp_cd and ph_doc_type='PAYOPD' and ph_doc_no=a.DISPID and ph_drug_cd=a.HOSPDRGID) as Packsize,
    (select PH_DIR_CD from PHT_ODREQ where pb_cmp_cd=a.pb_cmp_cd and ph_doc_type='PAYOPD' and ph_doc_no=a.DISPID and ph_drug_cd=a.HOSPDRGID) as sigCode,
    (select PH_DIR_DES from PHT_ODREQ where pb_cmp_cd=a.pb_cmp_cd and ph_doc_type='PAYOPD' and ph_doc_no=a.DISPID and ph_drug_cd=a.HOSPDRGID) as sigText,
    QUANTITY,
    UNITPRICE,
    CHARGEAMT
FROM v_despenseditems_2 a
where a.phar<>''

create view v_despenseditems_2
as

SELECT
    a.pb_cmp_cd,
    a.FN_DOC_TYPE,
    a.op_hn,
    s.op_hn_local,
    a.OP_VT_DATE,
    a.OP_VT_NO,
    a.op_asgn_date,
    a.op_asgn_no,
    a.FN_DOC_NO as InvNo,
    f.fn_trn_date as SVDate,
    g.fn_expssdataxml_cd as BillMuad,
    --(case f.pb_req_cd when '' then (select LCCODE from fnm_code_xml where fn_Type='S' and FN_CODE=f.fn_cd) else f.pb_req_cd end) as LCCODE,
--    f_bill_item_61(f.pb_cmp_cd, f.pb_modu_cd, f.pb_req_type, f.pb_req_no, f.pb_req_cd, f.fn_cd) AS STDCode,
--    f_bill_item_des61(f.pb_cmp_cd, f.pb_modu_cd, f.pb_req_type, f.pb_req_no, f.pb_req_cd, f.fn_cd) AS desc,
--    (b.fn_pay/(f.fn_amt/(case f.pb_req_qty when 0 then 1 else f.pb_req_qty end))) qty,
--    (f.fn_amt/(case f.pb_req_qty when 0 then 1 else f.pb_req_qty end)) as up,
--    f.fn_amt as ChargeAmt,
--    (f.fn_amt/(case f.pb_req_qty when 0 then 1 else f.pb_req_qty end)) as ClaimUp,
--    b.fn_pay as ChargeAmount,
    --(case f.fn_cd when '110103' then '1'
--                  when '110301' then '1'
--                  when '110101' then '1'
--                  when '110102' then '1'
--                  when '110104' then '1'
--                  when '110106' then '1'
--                  when '110107' then '1'
--                  when '110108' then '1'
--                  else '' end) as PHAR,
     f_phar_enable(f.fn_cd) as PHAR,
--    'OP1' as ClaimCat,
    f.pb_req_no as DispId,
    '1' as PrdCat,
     (case f.pb_req_cd when '' then (select LCCODE from fnm_code_xml where fn_Type='S' and FN_CODE=f.fn_cd) else f.pb_req_cd end) as Hospdrgid,
     f_bill_item_61_1(f.pb_cmp_cd, f.pb_modu_cd, f.pb_req_type, f.pb_req_no, f.pb_req_cd, f.fn_cd) AS DrgID,
     --'' as dfsCode,
     --'' as dfsText,
     (b.fn_pay/(f.fn_amt/(case f.pb_req_qty when 0 then 1 else f.pb_req_qty end))) as Quantity,
     (f.fn_amt/(case f.pb_req_qty when 0 then 1 else f.pb_req_qty end)) as UnitPrice,
     f.recno,
     b.fn_pay as ChargeAmt
--     (select PH_DIR_CD from PHT_ODREQ where pb_cmp_cd=a.pb_cmp_cd and ph_doc_type='PAYOPD' and ph_doc_no=f.pb_req_no) as sigCode,
--     (select PH_DIR_DES from PHT_ODREQ where pb_cmp_cd=a.pb_cmp_cd and ph_doc_type='PAYOPD' and ph_doc_no=f.pb_req_no) as sigText,
FROM FNT_RECEPT_HEAD a
LEFT JOIN
    FNT_RECEPT_DETAIL_opd b ON(a.PB_CMP_CD=b.pb_cmp_cd
    AND a.FN_DOC_NO=b.FN_DOC_NO
    AND a.FN_DOC_TYPE=b.FN_DOC_TYPE)
LEFT JOIN
    fnm_pay c ON(c.fn_pay_cd=a.fn_pay_cd)
LEFT JOIN
    FNT_OP_KEEP f ON(f.recno=b.ref_rec_no)
LEFT JOIN
    fnm_code g ON(g.fn_cd=b.fn_cd)
LEFT JOIN
    opm_pt h ON(h.op_hn=a.op_hn)
LEFT JOIN
    opm_pt_local s ON(s.op_hn=a.op_hn
    AND s.pb_cmp_cd=a.pb_cmp_cd)
LEFT JOIN
    OPT_ASSIGN x ON(x.pb_cmp_cd=a.pb_cmp_cd
    AND x.op_hn=a.op_hn
    AND x.op_vt_date=a.op_vt_date
    AND x.op_vt_no=a.op_vt_no
    AND x.op_asgn_date=a.op_asgn_date
    AND x.op_asgn_no=a.op_asgn_no)
WHERE
    a.fn_pay_sts=''
    and f.fn_amt<>0
    and a.PB_CMP_CD='1'
           AND a.FN_DOC_TYPE='003'
           AND a.fn_doc_no='2018000040';
           
select * from SDT_BillDispItems ;

43105815

call p_insert_BILLTRAN1('1', '2018000040', '003', '2018000070');

select * from fnt_op_keep where pb_cmp_cd='1' and op_hn='2010067094' and op_vt_date='2018-01-01';

select * from syscat.tables where tableid=1061

insert into SDT_BillDispItems(PB_CMP_CD, FN_DOC_TYPE, OP_HN, OP_VT_DATE, OP_VT_NO, OP_ASGN_DATE, OP_ASGN_NO, INVNO,
       DISPID, PRDCAT, HOSPDRGID, DRGID, PACKSIZE,	SIGCODE, SIGTEXT, QUANTITY, UNITPRICE, CHARGEAMT, HIS_SessionId)
       
       select PB_CMP_CD, FN_DOC_TYPE, OP_HN, OP_VT_DATE, OP_VT_NO, OP_ASGN_DATE, OP_ASGN_NO, INVNO,
       nullif(coalesce(DISPID, ''), nullif(coalesce(PRDCAT, ''), ''), coalesce(HOSPDRGID, ''), coalesce(DRGID, ''), coalesce(PACKSIZE, ''),	coalesce(SIGCODE, ''), coalesce(SIGTEXT, ''), QUANTITY, UNITPRICE, CHARGEAMT, 'xxx' from v_despenseditems1_2
       WHERE PB_CMP_CD='1'
           AND FN_DOC_TYPE='003'
           AND INVNO='2018000040';
           
 insert into SDT_BillDisp(PB_CMP_CD, FN_DOC_TYPE, OP_HN, OP_VT_DATE, OP_VT_NO, OP_ASGN_DATE,
        OP_ASGN_NO, DISPID, INVNO, PID, PRESCDT, DISPDT, PRESCB, ITEMCNT, CHARGEAMT, CLAIMAMT, PAID, HIS_SessionId)
       select PB_CMP_CD, FN_DOC_TYPE, OP_HN, OP_VT_DATE, OP_VT_NO, OP_ASGN_DATE,
        OP_ASGN_NO, DISPID, INVNO, PID, PRESCDT, DISPDT, coalesce(PRESCB, '0001'), ITEMCNT, coalesce(CHARGEAMT, 0), coalesce(CLAIMAMT, 0), coalesce(PAID, 0), 'xxx'
        from v_bill_disp2 a where a.PB_CMP_CD='1'
             and a.InvNo='2018000040'
             and a.FN_DOC_TYPE='003';
             
select * from syscat.functions where funcschema='DB2ADMIN' and funcname like 'GET%'

select * from SDT_BILLITEMS

create table ttm_tel(
       ID bigint GENERATED ALWAYS AS IDENTITY(START WITH 1, INCREMENT BY 1, NO CACHE) primary key,
       RegisterId varchar(20) not null default '',
       callId varchar(20) not null default ''
)

insert into ttm_tel(RegisterId, callId)values('Nu', '');
insert into ttm_tel(RegisterId, callId)values('Tai', '');
insert into ttm_tel(RegisterId, callId)values('Klub', '');

select * from SDT_BILLTRAN where hn_local='2010018042';

select * from SDT_BILLITEMS where op_hn='2010036060';

SELECT
    PB_CMP_CD,
    FN_DOC_TYPE,
    oP_HN,
    OP_VT_DATE,
    OP_VT_NO,
    OP_ASGN_DATE,
    OP_ASGN_NO,
    INVNO,
    SVDATE,
    BILLMUAD,
    LCCODE,
    STDCODE,
    DESC,
    QTY,
    UP,
    CHARGEAMT,
    CLAIMUP,
    CHARGEAMOUNT, SVREFID, CLAIMCAT, PACKSIZE, SIGCODE ,SIGTEXT HIS_SESSIONID PB_STATUS PB_USER_CREATE PB_USER_LAST PB_USER_NOW PB_NOW
FROM SDT_BILLITEMS
WHERE op_hn='2010036060';

select * from syscat.procedures where procname='P_INSERT_BILLTRAN1';

create procedure p_insert_BILLTRAN1(in ipb_cmp_cd varchar(20), in ifn_doc_no varchar(20), in ifn_doc_type varchar(20), in iSessionId varchar(20))
LANGUAGE SQL
BEGIN NOT ATOMIC
--   TRAN
     declare charge double default 0;
     declare icd10_check varchar(20) default '';
     set icd10_check = (select PB_CMP_CD from v_opdx where pb_cmp_cd=ipb_cmp_cd and InvNo=ifn_doc_no and fn_doc_type=ifn_doc_type fetch first 1 rows only);
     if (icd10_check is null or icd10_check='') then
        return -1;
     end if;

     insert into SDT_BILLTRAN (pb_cmp_cd, hn, op_hn, fn_doc_type,
         op_vt_date, op_vt_no, op_asgn_date, op_asgn_no,
         DTTran, Invno, Amount, TFlag, pid, Name, op_name, op_sname,
         HMAIN, HCODE, PayPlan, ClaimAmt, OtherPayPlan, HIS_SessionId, HN_LOCAL, pfx, fn_doc_datetime)
         select a.PB_CMP_CD, substr(c.op_hn_local, 3, 8), a.OP_HN, a.FN_DOC_TYPE,
                a.OP_VT_DATE, a.OP_VT_NO, a.OP_ASGN_DATE, a.OP_ASGN_NO,
                a.pb_now, a.FN_DOC_NO, sum(f.fn_paid_amt), 'A',
                b.op_id_no, PTNAME(a.OP_HN), b.op_name, b.op_sname,
                g.pb_nsho_id, g.pb_nsho_id, '80',
                NULLIF(sum(f.fn_paid_amt), 0), '0', iSessionId, c.op_hn_local, b.pb_pfx_des, a.pb_now
       from FNT_RECEPT_HEAD a
       left join opm_pt b on (a.OP_HN=b.op_hn)
       left join opm_pt_local c on (a.PB_CMP_CD=c.pb_cmp_cd and a.OP_HN=c.op_hn)
       left join fnt_recept_detail f on (a.PB_CMP_CD=f.pb_cmp_cd and a.fn_doc_no=f.fn_doc_no and a.FN_DOC_TYPE=f.FN_DOC_TYPE)
       left join PBM_CMP g on (a.PB_CMP_CD=g.pb_cmp_cd)
       where a.pb_cmp_cd=ipb_cmp_cd and --a.op_hn=iop_hn and
       a.fn_doc_no=ifn_doc_no and a.fn_doc_type=ifn_doc_type
       group by a.PB_CMP_CD, a.FN_DOC_DATE, a.FN_DOC_NO, a.FN_DOC_TYPE, a.OP_HN,
                a.OP_VT_DATE, a.OP_VT_NO, a.OP_ASGN_DATE, a.OP_ASGN_NO,
                a.FN_DOC_DATE, a.FN_DOC_NO, b.op_id_no, g.pb_nsho_id, c.op_hn_local, b.op_name, b.op_sname, b.pb_pfx_des, a.pb_now;
--   TRAN ITEMS
       insert into SDT_BILLITEMS (PB_CMP_CD, FN_DOC_TYPE, OP_HN, OP_VT_DATE, OP_VT_NO, OP_ASGN_DATE, OP_ASGN_NO, INVNO,
         SVDATE, BILLMUAD, LCCODE, STDCODE, DESC, QTY, UP, CHARGEAMT, CLAIMUP, CHARGEAMOUNT, SVREFID, CLAIMCAT, HIS_SessionId, PACKSIZE, SIGCODE, SIGTEXT)
       select PB_CMP_CD, FN_DOC_TYPE, OP_HN, OP_VT_DATE, OP_VT_NO, OP_ASGN_DATE, OP_ASGN_NO, INVNO,
         SVDATE, BILLMUAD, coalesce(LCCODE, ''), coalesce(STDCODE, ''), coalesce(DESC, ''), QTY, UP, CHARGEAMT, CLAIMUP, CHARGEAMOUNT, coalesce(SVREFID, ''), CLAIMCAT, iSessionId, coalesce(PACKSIZE, ''), coalesce(SIGCODE, ''), coalesce(SIGTEXT, '')
         from V_ITEMS_SSDATA2_3 where pb_cmp_cd=ipb_cmp_cd and --op_hn=iop_hn and
         INVNO=ifn_doc_no and fn_doc_type=ifn_doc_type;
       --set error = 'SDT_BILLITEMS';
       -- Dispensing
       insert into SDT_BillDisp(PB_CMP_CD, FN_DOC_TYPE, OP_HN, OP_VT_DATE, OP_VT_NO, OP_ASGN_DATE,
        OP_ASGN_NO, DISPID, INVNO, PID, PRESCDT, DISPDT, PRESCB, ITEMCNT, CHARGEAMT, CLAIMAMT, PAID, HIS_SessionId)
       select PB_CMP_CD, FN_DOC_TYPE, OP_HN, OP_VT_DATE, OP_VT_NO, OP_ASGN_DATE,
        OP_ASGN_NO, DISPID, INVNO, PID, PRESCDT, DISPDT, coalesce(PRESCB, '0001'), ITEMCNT, coalesce(CHARGEAMT, 0), coalesce(CLAIMAMT, 0), coalesce(PAID, 0), iSessionId
        from v_bill_disp2 a where a.PB_CMP_CD=ipb_cmp_cd
             and a.InvNo=ifn_doc_no
             and a.FN_DOC_TYPE=ifn_doc_type;
       --set error = 'SDT_BillDisp';

       -- Dispensing ITEMS
       insert into SDT_BillDispItems(PB_CMP_CD, FN_DOC_TYPE, OP_HN, OP_VT_DATE, OP_VT_NO, OP_ASGN_DATE, OP_ASGN_NO, INVNO,
       DISPID, PRDCAT, HOSPDRGID, DRGID, PACKSIZE,	SIGCODE, SIGTEXT, QUANTITY, UNITPRICE, CHARGEAMT, HIS_SessionId)
       select PB_CMP_CD, FN_DOC_TYPE, OP_HN, OP_VT_DATE, OP_VT_NO, OP_ASGN_DATE, OP_ASGN_NO, INVNO,
       DISPID, PRDCAT, HOSPDRGID, DRGID, coalesce(PACKSIZE, ''),	coalesce(SIGCODE, ''), coalesce(SIGTEXT, ''), QUANTITY, UNITPRICE, CHARGEAMT, iSessionId from v_despenseditems1_2
       WHERE PB_CMP_CD=ipb_cmp_cd
           AND FN_DOC_TYPE=ifn_doc_type
           AND INVNO=ifn_doc_no;
       --set error = 'SDT_BillDispItems';
       --  OPServices
       insert into SDT_OPServices(PB_CMP_CD, FN_DOC_TYPE, OP_HN, OP_VT_DATE, OP_VT_NO, OP_ASGN_DATE, OP_ASGN_NO, INVNO, SVID, CLASSX, HCODE, PID, CAREACCOUNT, TYPESERV, TYPEIN, TYPEOUT, DTAPPOINT, SVPID, CLINIC, BEGDT, ENDDT, SVCHARGE, CLAIMCAT, OrderId, HIS_SessionId, CODESET)
       select PB_CMP_CD, FN_DOC_TYPE, OP_HN, OP_VT_DATE, OP_VT_NO, OP_ASGN_DATE, OP_ASGN_NO, INVNO, coalesce(SVID, ''), coalesce(CLASS, ''), coalesce(HCODE, ''), coalesce(PID, ''), coalesce(CAREACCOUNT, ''), '', coalesce(TYPEIN, ''), coalesce(TYPEOUT, ''), coalesce(DTAPPOINT, ''), coalesce(SVPID, ''), coalesce(CLINIC, ''), BEGDT, ENDDT, coalesce(SVCHARGE, 0), coalesce(CLAIMCAT, ''), 1, iSessionId, 'TT'
       from v_opservice_ec where pb_cmp_cd=ipb_cmp_cd and InvNo=ifn_doc_no and fn_doc_type=ifn_doc_type;-- fetch first 1 rows only;

                 insert into  SDT_OPServices(PB_CMP_CD, FN_DOC_TYPE, OP_HN, OP_VT_DATE, OP_VT_NO, OP_ASGN_DATE, OP_ASGN_NO, INVNO, SVID, CLASSX, HCODE, PID, CAREACCOUNT, TYPESERV, TYPEIN, TYPEOUT, DTAPPOINT, SVPID, CLINIC, BEGDT, ENDDT, SVCHARGE, CLAIMCAT, OrderId, HIS_SessionId)
                 select PB_CMP_CD, FN_DOC_TYPE, OP_HN, OP_VT_DATE, OP_VT_NO, OP_ASGN_DATE, OP_ASGN_NO, INVNO, coalesce(SVID, ''), coalesce(CLASS, ''), coalesce(HCODE, ''), coalesce(PID, ''), coalesce(CAREACCOUNT, ''), '', coalesce(TYPEIN, ''), coalesce(TYPEOUT, ''), coalesce(DTAPPOINT, ''), coalesce(SVPID, ''), coalesce(CLINIC, ''), BEGDT, ENDDT, coalesce(SVCHARGE, 0), coalesce(CLAIMCAT, ''), 2, iSessionId
                              from v_opservice_xr where pb_cmp_cd=ipb_cmp_cd and InvNo=ifn_doc_no and fn_doc_type=ifn_doc_type;

                 insert into  SDT_OPServices(PB_CMP_CD, FN_DOC_TYPE, OP_HN, OP_VT_DATE, OP_VT_NO, OP_ASGN_DATE, OP_ASGN_NO, INVNO, SVID, CLASSX, HCODE, PID, CAREACCOUNT, TYPESERV, TYPEIN, TYPEOUT, DTAPPOINT, SVPID, CLINIC, BEGDT, ENDDT, SVCHARGE, CLAIMCAT, OrderId, HIS_SessionId)
                 select PB_CMP_CD, FN_DOC_TYPE, OP_HN, OP_VT_DATE, OP_VT_NO, OP_ASGN_DATE, OP_ASGN_NO, INVNO, coalesce(SVID, ''), coalesce(CLASS, ''), coalesce(HCODE, ''), coalesce(PID, ''), coalesce(CAREACCOUNT, ''), '', coalesce(TYPEIN, ''), coalesce(TYPEOUT, ''), coalesce(DTAPPOINT, ''), coalesce(SVPID, ''), coalesce(CLINIC, ''), BEGDT, ENDDT, coalesce(SVCHARGE, 0), coalesce(CLAIMCAT, ''), 3, iSessionId
                              from v_opservice_lb where pb_cmp_cd=ipb_cmp_cd and InvNo=ifn_doc_no and fn_doc_type=ifn_doc_type;

                 insert into  SDT_OPServices(PB_CMP_CD, FN_DOC_TYPE, OP_HN, OP_VT_DATE, OP_VT_NO, OP_ASGN_DATE, OP_ASGN_NO, INVNO, SVID, CLASSX, HCODE, PID, CAREACCOUNT, TYPESERV, TYPEIN, TYPEOUT, DTAPPOINT, SVPID, CLINIC, BEGDT, ENDDT, SVCHARGE, CLAIMCAT, OrderId, HIS_SessionId)
                 select PB_CMP_CD, FN_DOC_TYPE, OP_HN, OP_VT_DATE, OP_VT_NO, OP_ASGN_DATE, OP_ASGN_NO, INVNO, coalesce(SVID, ''), coalesce(CLASS, ''), coalesce(HCODE, ''), coalesce(PID, ''), coalesce(CAREACCOUNT, ''), '', coalesce(TYPEIN, ''), coalesce(TYPEOUT, ''), coalesce(DTAPPOINT, ''), coalesce(SVPID, ''), coalesce(CLINIC, ''), BEGDT, ENDDT, coalesce(SVCHARGE, 0), coalesce(CLAIMCAT, ''), 4, iSessionId
                              from v_opservice_or1 where pb_cmp_cd=ipb_cmp_cd and InvNo=ifn_doc_no and fn_doc_type=ifn_doc_type;

       insert into SDT_OPDx(PB_CMP_CD, FN_DOC_TYPE, OP_HN, OP_VT_DATE, OP_VT_NO, OP_ASGN_DATE, OP_ASGN_NO, INVNO, CLASSX, SL, SVID, CODESET, CODE, DESC, HIS_SessionId)
       --select PB_CMP_CD, FN_DOC_TYPE, OP_HN, OP_VT_DATE, OP_VT_NO, OP_ASGN_DATE, OP_ASGN_NO, INVNO, coalesce(CLASS, ''), ROW_NUMBER() OVER () as ls, coalesce(SVID, ''), coalesce(CODESET, ''), coalesce(CODE, ''), coalesce(DESC, ''), iSessionId
       select PB_CMP_CD, FN_DOC_TYPE, OP_HN, OP_VT_DATE, OP_VT_NO, OP_ASGN_DATE, OP_ASGN_NO, INVNO, coalesce(CLASS, ''), ROW_NUMBER() OVER () as ls, coalesce(SVID, ''), 'IT', coalesce(CODE, ''), coalesce(DESC, ''), iSessionId
                              from v_opdx where pb_cmp_cd=ipb_cmp_cd and InvNo=ifn_doc_no and fn_doc_type=ifn_doc_type;
       --set error = 'SDT_OPDx 10';
       insert into SDT_OPDx(PB_CMP_CD, FN_DOC_TYPE, OP_HN, OP_VT_DATE, OP_VT_NO, OP_ASGN_DATE, OP_ASGN_NO, INVNO, CLASSX, SL, SVID, CODESET, CODE, DESC, HIS_SessionId)
       select PB_CMP_CD, FN_DOC_TYPE, OP_HN, OP_VT_DATE, OP_VT_NO, OP_ASGN_DATE, OP_ASGN_NO, INVNO, coalesce(CLASS, ''), ROW_NUMBER() OVER () as ls, coalesce(SVID, ''), 'IN', coalesce(CODE, ''), coalesce(DESC, ''), iSessionId
                                            from v_opdx_or where pb_cmp_cd=ipb_cmp_cd and InvNo=ifn_doc_no and fn_doc_type=ifn_doc_type;
       --set error = 'SDT_OPDx 9';
end


select * from syscat.views where viewname='V_ITEMS_SSDATA2_3';


create view V_ITEMS_SSDATA2_3
as
select a.PB_CMP_CD,
    a.FN_DOC_TYPE,
    a.OP_HN,
    a.OP_VT_DATE,
    a.OP_VT_NO,
    a.OP_ASGN_DATE,
    a.OP_ASGN_NO,
    a.INVNO,
    a.SVDATE,
    a.BILLMUAD,
    a.LCCODE,
    a.STDCODE,
    a.DESC,
    sum(a.QTY) as QTY,
    a.UP,
    sum(a.CHARGEAMT) as CHARGEAMT,
    a.CLAIMUP,
    sum(a.CHARGEAMOUNT) as CHARGEAMOUNT,
    --(case a.PHAR when '1' then f_req_no_nhso61_1(a.PB_CMP_CD, a.OP_HN, a.OP_VT_DATE, a.OP_VT_NO, a.OP_ASGN_DATE, a.OP_ASGN_NO, a.LCCODE) else '' end) as SvRefId,
    (case a.PHAR when '1' then a.pb_req_no else '' end) as SvRefId,
    (case a.PHAR when '1' then (select PH_UNIT_DES from PHT_ODREQ where pb_cmp_cd=a.pb_cmp_cd and ph_doc_type='PAYOPD' and ph_doc_no=a.pb_req_no and ph_drug_cd=a.pb_req_cd)
    else '' end) as Packsize,
    (case a.PHAR when '1' then (select PH_DIR_CD from PHT_ODREQ where pb_cmp_cd=a.pb_cmp_cd and ph_doc_type='PAYOPD' and ph_doc_no=a.pb_req_no and ph_drug_cd=a.pb_req_cd)
    else '' end) as sigCode,
    (case a.PHAR when '1' then (select PH_DIR_DES from PHT_ODREQ where pb_cmp_cd=a.pb_cmp_cd and ph_doc_type='PAYOPD' and ph_doc_no=a.pb_req_no and ph_drug_cd=a.pb_req_cd)
    else '' end) as sigText,
    a.CLAIMCAT
from V_ITEMS_SSDATA1_3 a
--inner join
   --PHT_ODREQ b on (b.pb_cmp_cd=a.PB_CMP_CD and b.ph_doc_type='PAYOPD' and b.ph_doc_no=a.pb_req_no and b.ph_drug_cd=a.pb_req_cd)
--where pb_cmp_cd='1' and InvNo='2017000100' and FN_DOC_TYPE='003'
group by
 a.PB_CMP_CD,
    a.FN_DOC_TYPE,
    a.OP_HN,
    a.OP_VT_DATE,
    a.OP_VT_NO,
    a.OP_ASGN_DATE,
    a.OP_ASGN_NO,
    a.INVNO,
    a.SVDATE,
    a.BILLMUAD,
    a.LCCODE,
    a.STDCODE,
    a.DESC,
    a.UP,
    a.CLAIMUP,
    a.PHAR,
    a.CLAIMCAT,
    a.pb_req_no,
    a.pb_req_cd


select * from V_ITEMS_SSDATA2_3 where pb_cmp_cd='1' and invno='2018003338' and fn_doc_type='003';

select * from syscat.views where viewname='V_ITEMS_SSDATA2_3';

create view V_ITEMS_SSDATA2_3
as
select a.PB_CMP_CD,
    a.FN_DOC_TYPE,
    a.OP_HN,
    a.OP_VT_DATE,
    a.OP_VT_NO,
    a.OP_ASGN_DATE,
    a.OP_ASGN_NO,
    a.INVNO,
    a.SVDATE,
    a.BILLMUAD,
    a.LCCODE,
    a.STDCODE,
    a.DESC,
    sum(a.QTY) as QTY,
    a.UP,
    sum(a.CHARGEAMT) as CHARGEAMT,
    a.CLAIMUP,
    sum(a.CHARGEAMOUNT) as CHARGEAMOUNT,
    --(case a.PHAR when '1' then f_req_no_nhso61_1(a.PB_CMP_CD, a.OP_HN, a.OP_VT_DATE, a.OP_VT_NO, a.OP_ASGN_DATE, a.OP_ASGN_NO, a.LCCODE) else '' end) as SvRefId,
    (case a.PHAR when '1' then a.pb_req_no else '' end) as SvRefId,
    (case a.PHAR when '1' then (select PH_UNIT_DES from PHT_ODREQ where pb_cmp_cd=a.pb_cmp_cd and ph_doc_type='PAYOPD' and ph_doc_no=a.pb_req_no and ph_drug_cd=a.pb_req_cd)
    else '' end) as Packsize,
    (case a.PHAR when '1' then (select PH_DIR_CD from PHT_ODREQ where pb_cmp_cd=a.pb_cmp_cd and ph_doc_type='PAYOPD' and ph_doc_no=a.pb_req_no and ph_drug_cd=a.pb_req_cd)
    else '' end) as sigCode,
    (case a.PHAR when '1' then (select PH_DIR_DES from PHT_ODREQ where pb_cmp_cd=a.pb_cmp_cd and ph_doc_type='PAYOPD' and ph_doc_no=a.pb_req_no and ph_drug_cd=a.pb_req_cd)
    else '' end) as sigText,
    a.CLAIMCAT
from V_ITEMS_SSDATA1_3 a
--inner join
   --PHT_ODREQ b on (b.pb_cmp_cd=a.PB_CMP_CD and b.ph_doc_type='PAYOPD' and b.ph_doc_no=a.pb_req_no and b.ph_drug_cd=a.pb_req_cd)
--where pb_cmp_cd='1' and InvNo='2017000100' and FN_DOC_TYPE='003'
group by
 a.PB_CMP_CD,
    a.FN_DOC_TYPE,
    a.OP_HN,
    a.OP_VT_DATE,
    a.OP_VT_NO,
    a.OP_ASGN_DATE,
    a.OP_ASGN_NO,
    a.INVNO,
    a.SVDATE,
    a.BILLMUAD,
    a.LCCODE,
    a.STDCODE,
    a.DESC,
    a.UP,
    a.CLAIMUP,
    a.PHAR,
    a.CLAIMCAT,
    a.pb_req_no,
    a.pb_req_cd
    
select * from syscat.views where viewname='V_ITEMS_SSDATA1_3';

CREATE view V_ITEMS_SSDATA1_3
as

SELECT
    PB_CMP_CD,
    FN_DOC_TYPE,
    OP_HN,
    OP_VT_DATE,
    OP_VT_NO,
    OP_ASGN_DATE,
    OP_ASGN_NO,
    INVNO,
    SVDATE,
    BILLMUAD,
    LCCODE,
    STDCODE,
    DESC,
    sum(QTY) as QTY,
    UP,
    sum(CHARGEAMT) as CHARGEAMT,
    CLAIMUP,
    sum(CHARGEAMOUNT) as CHARGEAMOUNT,
    PHAR,
    pb_req_no,
    pb_req_cd,
    CLAIMCAT
FROM V_ITEMS_SSDATA_3
WHERE pb_cmp_cd='1'
    AND InvNo='2018003338'
    AND FN_DOC_TYPE='003'
group by
PB_CMP_CD,
    FN_DOC_TYPE,
    OP_HN,
    OP_VT_DATE,
    OP_VT_NO,
    OP_ASGN_DATE,
    OP_ASGN_NO,
    INVNO,
    SVDATE,
    BILLMUAD,
    LCCODE,
    STDCODE,
    DESC,
    UP,
    CLAIMUP,
    PHAR,
    CLAIMCAT,
    pb_req_no,
    pb_req_cd


select * from syscat.views where viewname='V_ITEMS_SSDATA_3';

CREATE view V_ITEMS_SSDATA_3
as
SELECT
    a.pb_cmp_cd,
    a.FN_DOC_TYPE,
    a.op_hn,
    a.OP_VT_DATE,
    a.OP_VT_NO,
    a.op_asgn_date,
    a.op_asgn_no,
    a.FN_DOC_NO as InvNo,
    f.fn_trn_date as SVDate,
    g.fn_expssdataxml_cd as BillMuad,
    (case f.pb_req_cd when '' then (select LCCODE from fnm_code_xml where fn_Type='S' and FN_CODE=f.fn_cd) else f.pb_req_cd end) as LCCODE,
    f_bill_item_61_1(f.pb_cmp_cd, f.pb_modu_cd, f.pb_req_type, f.pb_req_no, f.pb_req_cd, f.fn_cd) AS STDCode,
    f_bill_item_des61(f.pb_cmp_cd, f.pb_modu_cd, f.pb_req_type, f.pb_req_no, f.pb_req_cd, f.fn_cd) AS desc,
    --(case f.pb_req_qty when 0 then 1 else f.pb_req_qty end) as qty,
    (f.fn_amt/(f.fn_amt/(case f.pb_req_qty when 0 then 1 else f.pb_req_qty end))) qty,
    (f.fn_amt/(case f.pb_req_qty when 0 then 1 else f.pb_req_qty end)) as up,
    f.fn_amt as ChargeAmt,
    --b.fn_pay as ChargeAmt,
    (f.fn_amt/(case f.pb_req_qty when 0 then 1 else f.pb_req_qty end)) as ClaimUp,
    --f.fn_amt as ChargeAmount,
    b.fn_pay as ChargeAmount,
    --f.fn_amt as ChargeAmount,
    --(case f.fn_cd when '110103' then f.pb_req_no else '' end) as SvRefId,
    --(case f.fn_cd when '110103' then '1' when '110301' then '1' else '' end) as PHAR,
    f_phar_enable(f.fn_cd) as PHAR,
    f.pb_req_no,
    f.pb_req_cd,
    --(case f_phar_enable(f.fn_cd) when '1' then (select PH_UNIT_DES from PHT_ODREQ where pb_cmp_cd=a.pb_cmp_cd and ph_doc_type='PAYOPD' and ph_doc_no=f.pb_req_no and ph_drug_cd=f.pb_req_cd)
--    else '' end) as Packsize,
--    (case f_phar_enable(f.fn_cd) when '1' then (select PH_DIR_CD from PHT_ODREQ where pb_cmp_cd=a.pb_cmp_cd and ph_doc_type='PAYOPD' and ph_doc_no=f.pb_req_no and ph_drug_cd=f.pb_req_cd)
--    else '' end) as sigCode,
--    (case f_phar_enable(f.fn_cd) when '1' then (select PH_DIR_DES from PHT_ODREQ where pb_cmp_cd=a.pb_cmp_cd and ph_doc_type='PAYOPD' and ph_doc_no=f.pb_req_no and ph_drug_cd=f.pb_req_cd)
--    else '' end) as sigText,
    'OP1' as ClaimCat
FROM FNT_RECEPT_HEAD a
LEFT JOIN
    FNT_RECEPT_DETAIL_opd b ON(a.PB_CMP_CD=b.pb_cmp_cd
    AND a.FN_DOC_NO=b.FN_DOC_NO
    AND a.FN_DOC_TYPE=b.FN_DOC_TYPE)
LEFT JOIN
    fnm_pay c ON(c.fn_pay_cd=a.fn_pay_cd)
LEFT JOIN
    FNT_OP_KEEP f ON(f.recno=b.ref_rec_no)
LEFT JOIN
    fnm_code g ON(g.fn_cd=b.fn_cd)
LEFT JOIN
    opm_pt h ON(h.op_hn=a.op_hn)
LEFT JOIN
    opm_pt_local s ON(s.op_hn=a.op_hn
    AND s.pb_cmp_cd=a.pb_cmp_cd)
LEFT JOIN
    OPT_ASSIGN x ON(x.pb_cmp_cd=a.pb_cmp_cd
    AND x.op_hn=a.op_hn
    AND x.op_vt_date=a.op_vt_date
    AND x.op_vt_no=a.op_vt_no
    AND x.op_asgn_date=a.op_asgn_date
    AND x.op_asgn_no=a.op_asgn_no)
WHERE --a.pb_cmp_cd='1' and s.op_hn_local='2002009658' and a.op_asgn_date='2013-10-29' and
    a.fn_pay_sts='' --and g.fn_changeitem_cd<>'31'
    and f.fn_amt<>0
    --and a.PB_CMP_CD='1'
    --and a.fn_doc_no='2017000100'
    --and a.FN_DOC_TYPE='003'
    --and g.fn_cd<>'111402'
    --AND a.FN_DOC_TYPE='002'
    --and a.fn_doc_no='2018006706'
    --AND c.fn_pay_cd2='U'
    --AND g.fn_changeitem_cd in ('21', '61', '71', '81', '91', 'A1', 'D1', 'E1', '51', 'H1', 'C1', 'J1') --AND f.pb_req_qty=1 --and a.PB_CMP_CD='1'
    --    --AND
    --    ( ------- -
    --        F.FN_REF_NO<>'' --OR F.FN_REF_NO IS NULL
    --        OR F.PB_REQ_TYPE<>''-- OR F.PB_REQ_TYPE IS NULL
    --        OR F.PB_REQ_NO<>''
    --    ) --AND F.OP_HN='1992005514'


select * from SDT_OPSERVICES where pb_cmp_cd='1' and invno='2018001037';

select * from SDT_BILLITEMS where pb_cmp_cd='1' and invno='2018001037';

select * from SDT_BILLITEMS where PB_STATUS<>'';

update SDT_BILLITEMS set pb_status='' where pb_status='DELETE';



select * from SDT_BILLITEMS where pb_cmp_cd='1' and invno='2018004393' and fn_doc_type='003' and pb_status='';

select * from SDT_BILLTRAN;

select * from SDT_BILLDISP where dispdt is null;

select * from SDT_BILLDISP where op_asgn_date='2018-02-08' and op_hn='2018001866';

update SDT_BILLDISP set prescdt='2018-02-08 18:27:19' , dispdt='2018-02-08 18:27:19' where op_hn='2018001866' and dispdt is null;

update SDT_BILLDISP set prescdt='2018-02-08 18:15:55' , dispdt='2018-02-08 18:15:55' where op_hn='2016009861' and dispdt is null;

update SDT_BILLDISP set prescdt='2018-02-07 02:02:26' , dispdt='2018-02-07 02:02:26' where op_hn='2018009341' and dispdt is null;

update SDT_BILLDISP set prescdt='2018-02-07 14:21:13' , dispdt='2018-02-07 14:21:13' where op_hn='2006001168' and dispdt is null;

select * from SDT_BILLDISP where date(prescdt)='2018-02-07' and op_hn='2018009341';

select * from SDT_BILLDISP where op_hn='2011075766';


update SDT_BILLDISP set prescdt='2018-1-31 11:56:07' , dispdt='2018-1-31 11:56:07' where op_hn='2010005640' and dispdt is null;

select * from SDT_BILLTRAN where pb_cmp_cd='1' and invno='2018000016';

select * from SDT_BILLDISPITEMS where pb_cmp_cd='1' and invno='2018000016';

select *  from FNT_OP_KEEP where pb_cmp_cd='1' and op_hn='2017000001' and op_vt_date='2017-01-01';

select * from FNM_CODE

select * from syscat.functions where funcschema='DB2ADMIN' and funcname like 'GET%';

select * from PBM_DEPART

drop view fn_items_list_check;


create view fn_items_list_check
as

select TIMESTAMP(a.fn_trn_date, a.fn_trn_time) as Datetime, b.op_hn_local, a.OP_HN, a.fn_cd, c.fn_desthi,
a.FN_AMT, a.PB_REQ_CD, a.PB_REQ_NO, a.PB_REQ_QTY, GETUSERDR(a.DR_CMP_CD, a.DR_CD) as dr_des, a.DR_CD, a.PB_CMP_CD, a.OP_VT_DATE, a.OP_VT_NO, a.OP_ASGN_DATE, a.OP_asgn_no,
a.pb_dep_cd, GETUSER(a.pb_cmp_cd, a.PB_USER_CREATE) as user_name, d.pb_dep_des, a.PB_USER_CREATE
from
FNT_OP_KEEP a
left join opm_pt_local b on (a.OP_HN=b.op_hn and a.PB_CMP_CD=b.pb_cmp_cd)
left join FNM_CODE c on (a.fn_cd=c.fn_cd)
left join PBM_DEPART d on(a.PB_DEP_CD=d.pb_dep_cd and a.PB_DEP_CMP_CD=d.PB_DEP_CMP_CD)
where a.pb_cmp_cd='1' and a.op_hn='2017000001' and a.op_vt_date='2017-01-01'
order by pb_req_cd, pb_req_no



select * from fn_items_list_check where pb_cmp_cd='1' and op_hn='2010035351' and op_vt_date='2018-05-16' and op_vt_no=164 and op_asgn_date='2018-05-16' --and op_asgn_no=164 --order by pb_req_cd, pb_req_no;

drop view v_assign_count;

create view v_assign_count
as
SELECT
    count(*) as countA,
    a.pb_cmp_cd,
    a.op_vt_no,
    a.op_vt_date,
    a.op_hn,
    c.op_hn_local,
    (b.pb_pfx_des||' '||b.op_name||'  '||b.op_sname) as ptname
    --op_asgn_no
FROM OPT_ASSIGN a
left join opm_pt b on(a.op_hn=b.op_hn)
left join opm_pt_local c on(c.pb_cmp_cd=a.pb_cmp_cd and c.op_hn=a.op_hn)
--WHERE pb_cmp_cd='1'
--    AND op_vt_date='2018-03-01'
    group by a.pb_cmp_cd, a.op_vt_no,
    a.op_vt_date,
    a.op_asgn_no,
    a.op_hn,
    c.op_hn_local,
    b.pb_pfx_des,b.op_name,b.op_sname;
    
drop view v_count;
    
drop view v_count_2;
    
drop view v_count_3;

drop view v_count_4;

drop view v_count_5;
    
create view v_count_2
as
select sum(countA) as countA,
    pb_cmp_cd,
    op_vt_no,
    op_vt_date,
    op_hn,
    op_hn_local,
    ptname from v_assign_count
    where pb_cmp_cd='1'
    AND op_vt_date between '2018-04-01' and '2018-04-30'
group by pb_cmp_cd, op_vt_no, op_vt_date,op_hn, op_hn_local, ptname
having sum(countA)=2

create view v_count_3
as
select sum(countA) as countA,
    pb_cmp_cd,
    op_vt_no,
    op_vt_date,
    op_hn,
    op_hn_local,
    ptname from v_assign_count
    where pb_cmp_cd='1'
    AND op_vt_date between '2018-04-01' and '2018-04-30'
group by pb_cmp_cd, op_vt_no, op_vt_date,op_hn, op_hn_local, ptname
having sum(countA)=3

drop view v_count_4;

create view v_count_4
as
select sum(countA) as countA,
    pb_cmp_cd,
    op_vt_no,
    op_vt_date,
    op_hn,
    op_hn_local,
    ptname from v_assign_count
    where pb_cmp_cd='1'
    AND op_vt_date between '2018-04-01' and '2018-04-30'
group by pb_cmp_cd, op_vt_no, op_vt_date,op_hn, op_hn_local, ptname
having sum(countA)=4


create view v_count_5
as
select sum(countA) as countA,
    pb_cmp_cd,
    op_vt_no,
    op_vt_date,
    op_hn,
    op_hn_local,
    ptname from v_assign_count
    where pb_cmp_cd='1'
    AND op_vt_date between '2018-04-01' and '2018-04-30'
group by pb_cmp_cd, op_vt_no, op_vt_date,op_hn, op_hn_local, ptname
having sum(countA)=5

    
select count(*) from v_count_2;
    
select count(*) from v_count_3;

select count(*) from v_count_4;

select count(*) from v_count_5;

SELECT *
--    dr_lic_no('1', a.ICD10_DR_CD) AS lic_dr,
--    fn_clinic_nhso(b.PB_DEP_CD) AS PB_DEP_CD
FROM PBT_OPD_ICD10H a
LEFT JOIN
    opt_assign b ON(a.pb_cmp_cd=b.pb_cmp_cd
    AND a.op_hn=b.op_hn
    AND a.op_vt_date=b.op_vt_date
    AND a.op_vt_no=b.op_vt_no
    AND a.op_asgn_date=b.op_asgn_date
    AND a.op_asgn_no=b.op_asgn_no)
WHERE a.pb_cmp_cd='1'
    AND a.op_hn='1993024514'
    AND a.op_vt_date='2018-04-20'
    AND a.op_vt_no=681
    AND a.op_asgn_date='2018-04-20'
    AND a.op_asgn_no=817
    
select * from FNT_RECEPT_HEAD where pb_cmp_cd='1' and fn_doc_no='2018014329' and fn_doc_type='002';

update FNT_RECEPT_HEAD set fn_pay_sts='CANCEL' where pb_cmp_cd='1' and fn_doc_no='2018014329' and fn_doc_type='002';


select * from FNT_RECEPT_HEAD where pb_cmp_cd='1' and fn_doc_type='002' and fn_doc_no='2018018044';

update FNT_RECEPT_HEAD where
('2018018052',
'2018018044',
'2018018039',
'2018017951',
'2018018195',
'2018018193',
'2018018112',
'2018018100',
'2018018092',
'2018018072',
'2018018300',
'2018018286',
'2018018282',
'2018018267',
'2018018662',
'2018018657',
'2018018634',
'2018018827',
'2018018816',
'2018018813',
'2018018811',
'2018018805',
'2018018802',
'2018018781',
'2018018770',
'2018018751',
'2018018743',
'2018018871',
'2018018861',
'2018019050',
'2018019004',
'2018018903',
'2018018898',
'2018019149',
'2018019143',
'2018019112',
'2018019086',
'2018019455',
'2018019411',
'2018019315',
'2018019553',
'2018019541')


select * from SDT_BILLTRAN where pb_cmp_cd='2'


select * from syscat.procedures  where procname='P_INSERT_BILLTRAN1';

drop procedure p_insert_BILLTRAN1;

create procedure p_insert_BILLTRAN1(in ipb_cmp_cd varchar(20), in ifn_doc_no varchar(20), in ifn_doc_type varchar(20), in iSessionId varchar(20))
LANGUAGE SQL
BEGIN NOT ATOMIC
--   TRAN
     declare charge double default 0;
     declare icd10_check varchar(20) default '';
     set icd10_check = (select PB_CMP_CD from v_opdx where pb_cmp_cd=ipb_cmp_cd and InvNo=ifn_doc_no and fn_doc_type=ifn_doc_type fetch first 1 rows only);
     if (icd10_check is null or icd10_check='') then
        return -1;
     end if;

     insert into SDT_BILLTRAN (pb_cmp_cd, hn, op_hn, fn_doc_type,
         op_vt_date, op_vt_no, op_asgn_date, op_asgn_no,
         DTTran, Invno, Amount, TFlag, pid, Name, op_name, op_sname,
         HMAIN, HCODE, PayPlan, ClaimAmt, OtherPayPlan, HIS_SessionId, HN_LOCAL, pfx, fn_doc_datetime)
         select a.PB_CMP_CD, substr(c.op_hn_local, 3, 8), a.OP_HN, a.FN_DOC_TYPE,
                a.OP_VT_DATE, a.OP_VT_NO, a.OP_ASGN_DATE, a.OP_ASGN_NO,
                a.pb_now, a.FN_DOC_NO, sum(f.fn_paid_amt), 'A',
                b.op_id_no, PTNAME(a.OP_HN), b.op_name, b.op_sname,
                g.pb_nsho_id, g.pb_nsho_id, '80',
                NULLIF(sum(f.fn_paid_amt), 0), '0', iSessionId, c.op_hn_local, b.pb_pfx_des, a.pb_now
       from FNT_RECEPT_HEAD a
       left join opm_pt b on (a.OP_HN=b.op_hn)
       left join opm_pt_local c on (a.PB_CMP_CD=c.pb_cmp_cd and a.OP_HN=c.op_hn)
       left join fnt_recept_detail f on (a.PB_CMP_CD=f.pb_cmp_cd and a.fn_doc_no=f.fn_doc_no and a.FN_DOC_TYPE=f.FN_DOC_TYPE)
       left join PBM_CMP g on (a.PB_CMP_CD=g.pb_cmp_cd)
       where a.pb_cmp_cd=ipb_cmp_cd and --a.op_hn=iop_hn and
       a.fn_doc_no=ifn_doc_no and a.fn_doc_type=ifn_doc_type
       group by a.PB_CMP_CD, a.FN_DOC_DATE, a.FN_DOC_NO, a.FN_DOC_TYPE, a.OP_HN,
                a.OP_VT_DATE, a.OP_VT_NO, a.OP_ASGN_DATE, a.OP_ASGN_NO,
                a.FN_DOC_DATE, a.FN_DOC_NO, b.op_id_no, g.pb_nsho_id, c.op_hn_local, b.op_name, b.op_sname, b.pb_pfx_des, a.pb_now;
--   TRAN ITEMS
       insert into SDT_BILLITEMS (PB_CMP_CD, FN_DOC_TYPE, OP_HN, OP_VT_DATE, OP_VT_NO, OP_ASGN_DATE, OP_ASGN_NO, INVNO,
         SVDATE, BILLMUAD, LCCODE, STDCODE, DESC, QTY, UP, CHARGEAMT, CLAIMUP, CHARGEAMOUNT, SVREFID, CLAIMCAT, HIS_SessionId, PACKSIZE, SIGCODE, SIGTEXT)
       select PB_CMP_CD, FN_DOC_TYPE, OP_HN, OP_VT_DATE, OP_VT_NO, OP_ASGN_DATE, OP_ASGN_NO, INVNO,
         SVDATE, BILLMUAD, coalesce(LCCODE, ''), coalesce(STDCODE, ''), coalesce(DESC, ''), QTY, UP, CHARGEAMT, CLAIMUP, CHARGEAMOUNT, coalesce(SVREFID, ''), CLAIMCAT, iSessionId, coalesce(PACKSIZE, ''), coalesce(SIGCODE, ''), coalesce(SIGTEXT, '')
         from V_ITEMS_SSDATA2_3 where pb_cmp_cd=ipb_cmp_cd and --op_hn=iop_hn and
         INVNO=ifn_doc_no and fn_doc_type=ifn_doc_type;
       --set error = 'SDT_BILLITEMS';
       -- Dispensing
       insert into SDT_BillDisp(PB_CMP_CD, FN_DOC_TYPE, OP_HN, OP_VT_DATE, OP_VT_NO, OP_ASGN_DATE,
        OP_ASGN_NO, DISPID, INVNO, PID, PRESCDT, DISPDT, PRESCB, ITEMCNT, CHARGEAMT, CLAIMAMT, PAID, HIS_SessionId)
       select PB_CMP_CD, FN_DOC_TYPE, OP_HN, OP_VT_DATE, OP_VT_NO, OP_ASGN_DATE,
        OP_ASGN_NO, DISPID, INVNO, PID, PRESCDT, DISPDT, coalesce(PRESCB, '0001'), ITEMCNT, coalesce(CHARGEAMT, 0), coalesce(CLAIMAMT, 0), coalesce(PAID, 0), iSessionId
        from v_bill_disp2 a where a.PB_CMP_CD=ipb_cmp_cd
             and a.InvNo=ifn_doc_no
             and a.FN_DOC_TYPE=ifn_doc_type;
       --set error = 'SDT_BillDisp';

       -- Dispensing ITEMS
       insert into SDT_BillDispItems(PB_CMP_CD, FN_DOC_TYPE, OP_HN, OP_VT_DATE, OP_VT_NO, OP_ASGN_DATE, OP_ASGN_NO, INVNO,
       DISPID, PRDCAT, HOSPDRGID, DRGID, PACKSIZE,	SIGCODE, SIGTEXT, QUANTITY, UNITPRICE, CHARGEAMT, HIS_SessionId)
       select PB_CMP_CD, FN_DOC_TYPE, OP_HN, OP_VT_DATE, OP_VT_NO, OP_ASGN_DATE, OP_ASGN_NO, INVNO,
       DISPID, PRDCAT, HOSPDRGID, DRGID, coalesce(PACKSIZE, ''),	coalesce(SIGCODE, ''), coalesce(SIGTEXT, ''), QUANTITY, UNITPRICE, CHARGEAMT, iSessionId from v_despenseditems1_2
       WHERE PB_CMP_CD=ipb_cmp_cd
           AND FN_DOC_TYPE=ifn_doc_type
           AND INVNO=ifn_doc_no;
       --set error = 'SDT_BillDispItems';
       --  OPServices
       insert into SDT_OPServices(PB_CMP_CD, FN_DOC_TYPE, OP_HN, OP_VT_DATE, OP_VT_NO, OP_ASGN_DATE, OP_ASGN_NO, INVNO, SVID, CLASSX, HCODE, PID, CAREACCOUNT, TYPESERV, TYPEIN, TYPEOUT, DTAPPOINT, SVPID, CLINIC, BEGDT, ENDDT, SVCHARGE, CLAIMCAT, OrderId, HIS_SessionId, CODESET)
       select PB_CMP_CD, FN_DOC_TYPE, OP_HN, OP_VT_DATE, OP_VT_NO, OP_ASGN_DATE, OP_ASGN_NO, INVNO, coalesce(SVID, ''), coalesce(CLASS, ''), coalesce(HCODE, ''), coalesce(PID, ''), coalesce(CAREACCOUNT, ''), '', coalesce(TYPEIN, ''), coalesce(TYPEOUT, ''), coalesce(DTAPPOINT, ''), coalesce(SVPID, ''), coalesce(CLINIC, ''), BEGDT, ENDDT, coalesce(SVCHARGE, 0), coalesce(CLAIMCAT, ''), 1, iSessionId, 'TT'
       from v_opservice_ec where pb_cmp_cd=ipb_cmp_cd and InvNo=ifn_doc_no and fn_doc_type=ifn_doc_type;-- fetch first 1 rows only;

                 insert into  SDT_OPServices(PB_CMP_CD, FN_DOC_TYPE, OP_HN, OP_VT_DATE, OP_VT_NO, OP_ASGN_DATE, OP_ASGN_NO, INVNO, SVID, CLASSX, HCODE, PID, CAREACCOUNT, TYPESERV, TYPEIN, TYPEOUT, DTAPPOINT, SVPID, CLINIC, BEGDT, ENDDT, SVCHARGE, CLAIMCAT, OrderId, HIS_SessionId)
                 select PB_CMP_CD, FN_DOC_TYPE, OP_HN, OP_VT_DATE, OP_VT_NO, OP_ASGN_DATE, OP_ASGN_NO, INVNO, coalesce(SVID, ''), coalesce(CLASS, ''), coalesce(HCODE, ''), coalesce(PID, ''), coalesce(CAREACCOUNT, ''), '', coalesce(TYPEIN, ''), coalesce(TYPEOUT, ''), coalesce(DTAPPOINT, ''), coalesce(SVPID, ''), coalesce(CLINIC, ''), BEGDT, ENDDT, coalesce(SVCHARGE, 0), coalesce(CLAIMCAT, ''), 2, iSessionId
                              from v_opservice_xr where pb_cmp_cd=ipb_cmp_cd and InvNo=ifn_doc_no and fn_doc_type=ifn_doc_type;

                 insert into  SDT_OPServices(PB_CMP_CD, FN_DOC_TYPE, OP_HN, OP_VT_DATE, OP_VT_NO, OP_ASGN_DATE, OP_ASGN_NO, INVNO, SVID, CLASSX, HCODE, PID, CAREACCOUNT, TYPESERV, TYPEIN, TYPEOUT, DTAPPOINT, SVPID, CLINIC, BEGDT, ENDDT, SVCHARGE, CLAIMCAT, OrderId, HIS_SessionId)
                 select PB_CMP_CD, FN_DOC_TYPE, OP_HN, OP_VT_DATE, OP_VT_NO, OP_ASGN_DATE, OP_ASGN_NO, INVNO, coalesce(SVID, ''), coalesce(CLASS, ''), coalesce(HCODE, ''), coalesce(PID, ''), coalesce(CAREACCOUNT, ''), '', coalesce(TYPEIN, ''), coalesce(TYPEOUT, ''), coalesce(DTAPPOINT, ''), coalesce(SVPID, ''), coalesce(CLINIC, ''), BEGDT, ENDDT, coalesce(SVCHARGE, 0), coalesce(CLAIMCAT, ''), 3, iSessionId
                              from v_opservice_lb where pb_cmp_cd=ipb_cmp_cd and InvNo=ifn_doc_no and fn_doc_type=ifn_doc_type;

                 insert into  SDT_OPServices(PB_CMP_CD, FN_DOC_TYPE, OP_HN, OP_VT_DATE, OP_VT_NO, OP_ASGN_DATE, OP_ASGN_NO, INVNO, SVID, CLASSX, HCODE, PID, CAREACCOUNT, TYPESERV, TYPEIN, TYPEOUT, DTAPPOINT, SVPID, CLINIC, BEGDT, ENDDT, SVCHARGE, CLAIMCAT, OrderId, HIS_SessionId)
                 select PB_CMP_CD, FN_DOC_TYPE, OP_HN, OP_VT_DATE, OP_VT_NO, OP_ASGN_DATE, OP_ASGN_NO, INVNO, coalesce(SVID, ''), coalesce(CLASS, ''), coalesce(HCODE, ''), coalesce(PID, ''), coalesce(CAREACCOUNT, ''), '', coalesce(TYPEIN, ''), coalesce(TYPEOUT, ''), coalesce(DTAPPOINT, ''), coalesce(SVPID, ''), coalesce(CLINIC, ''), BEGDT, ENDDT, coalesce(SVCHARGE, 0), coalesce(CLAIMCAT, ''), 4, iSessionId
                              from v_opservice_or1 where pb_cmp_cd=ipb_cmp_cd and InvNo=ifn_doc_no and fn_doc_type=ifn_doc_type;

       insert into SDT_OPDx(PB_CMP_CD, FN_DOC_TYPE, OP_HN, OP_VT_DATE, OP_VT_NO, OP_ASGN_DATE, OP_ASGN_NO, INVNO, CLASSX, SL, SVID, CODESET, CODE, DESC, HIS_SessionId)
       --select PB_CMP_CD, FN_DOC_TYPE, OP_HN, OP_VT_DATE, OP_VT_NO, OP_ASGN_DATE, OP_ASGN_NO, INVNO, coalesce(CLASS, ''), ROW_NUMBER() OVER () as ls, coalesce(SVID, ''), coalesce(CODESET, ''), coalesce(CODE, ''), coalesce(DESC, ''), iSessionId
       select PB_CMP_CD, FN_DOC_TYPE, OP_HN, OP_VT_DATE, OP_VT_NO, OP_ASGN_DATE, OP_ASGN_NO, INVNO, coalesce(CLASS, ''), ROW_NUMBER() OVER () as ls, coalesce(SVID, ''), 'IT', coalesce(CODE, ''), coalesce(DESC, ''), iSessionId
                              from v_opdx where pb_cmp_cd=ipb_cmp_cd and InvNo=ifn_doc_no and fn_doc_type=ifn_doc_type;
       --set error = 'SDT_OPDx 10';
       insert into SDT_OPDx(PB_CMP_CD, FN_DOC_TYPE, OP_HN, OP_VT_DATE, OP_VT_NO, OP_ASGN_DATE, OP_ASGN_NO, INVNO, CLASSX, SL, SVID, CODESET, CODE, DESC, HIS_SessionId)
       select PB_CMP_CD, FN_DOC_TYPE, OP_HN, OP_VT_DATE, OP_VT_NO, OP_ASGN_DATE, OP_ASGN_NO, INVNO, coalesce(CLASS, ''), ROW_NUMBER() OVER () as ls, coalesce(SVID, ''), 'IN', coalesce(CODE, ''), coalesce(DESC, ''), iSessionId
                                            from v_opdx_or where pb_cmp_cd=ipb_cmp_cd and InvNo=ifn_doc_no and fn_doc_type=ifn_doc_type;
       --set error = 'SDT_OPDx 9';
end


select * from PBM_CMP

create procedure p_insert_BILLTRAN1(in ipb_cmp_cd varchar(20), in ifn_doc_no varchar(20), in ifn_doc_type varchar(20), in iSessionId varchar(20))
LANGUAGE SQL
BEGIN NOT ATOMIC
--   TRAN
     declare charge double default 0;
     declare icd10_check varchar(20) default '';
     set icd10_check = (select PB_CMP_CD from v_opdx where pb_cmp_cd=ipb_cmp_cd and InvNo=ifn_doc_no and fn_doc_type=ifn_doc_type fetch first 1 rows only);
     if (icd10_check is null or icd10_check='') then
        return -1;
     end if;

     insert into SDT_BILLTRAN (pb_cmp_cd, hn, op_hn, fn_doc_type,
         op_vt_date, op_vt_no, op_asgn_date, op_asgn_no,
         DTTran, Invno, Amount, TFlag, pid, Name, op_name, op_sname,
         HMAIN, HCODE, PayPlan, ClaimAmt, OtherPayPlan, HIS_SessionId, HN_LOCAL, pfx, fn_doc_datetime)
         select a.PB_CMP_CD, substr(c.op_hn_local, 3, 8), a.OP_HN, a.FN_DOC_TYPE,
                a.OP_VT_DATE, a.OP_VT_NO, a.OP_ASGN_DATE, a.OP_ASGN_NO,
                a.pb_now, a.FN_DOC_NO, sum(f.fn_paid_amt), 'A',
                b.op_id_no, PTNAME(a.OP_HN), b.op_name, b.op_sname,
                '11583', g.pb_nsho_id, '80',
                NULLIF(sum(f.fn_paid_amt), 0), '0', iSessionId, c.op_hn_local, b.pb_pfx_des, a.pb_now
       from FNT_RECEPT_HEAD a
       left join opm_pt b on (a.OP_HN=b.op_hn)
       left join opm_pt_local c on (a.PB_CMP_CD=c.pb_cmp_cd and a.OP_HN=c.op_hn)
       left join fnt_recept_detail f on (a.PB_CMP_CD=f.pb_cmp_cd and a.fn_doc_no=f.fn_doc_no and a.FN_DOC_TYPE=f.FN_DOC_TYPE)
       left join PBM_CMP g on (a.PB_CMP_CD=g.pb_cmp_cd)
       where a.pb_cmp_cd=ipb_cmp_cd and --a.op_hn=iop_hn and
       a.fn_doc_no=ifn_doc_no and a.fn_doc_type=ifn_doc_type
       group by a.PB_CMP_CD, a.FN_DOC_DATE, a.FN_DOC_NO, a.FN_DOC_TYPE, a.OP_HN,
                a.OP_VT_DATE, a.OP_VT_NO, a.OP_ASGN_DATE, a.OP_ASGN_NO,
                a.FN_DOC_DATE, a.FN_DOC_NO, b.op_id_no, g.pb_nsho_id, c.op_hn_local, b.op_name, b.op_sname, b.pb_pfx_des, a.pb_now;
--   TRAN ITEMS
       insert into SDT_BILLITEMS (PB_CMP_CD, FN_DOC_TYPE, OP_HN, OP_VT_DATE, OP_VT_NO, OP_ASGN_DATE, OP_ASGN_NO, INVNO,
         SVDATE, BILLMUAD, LCCODE, STDCODE, DESC, QTY, UP, CHARGEAMT, CLAIMUP, CHARGEAMOUNT, SVREFID, CLAIMCAT, HIS_SessionId, PACKSIZE, SIGCODE, SIGTEXT)
       select PB_CMP_CD, FN_DOC_TYPE, OP_HN, OP_VT_DATE, OP_VT_NO, OP_ASGN_DATE, OP_ASGN_NO, INVNO,
         SVDATE, BILLMUAD, coalesce(LCCODE, ''), coalesce(STDCODE, ''), coalesce(DESC, ''), QTY, UP, CHARGEAMT, CLAIMUP, CHARGEAMOUNT, coalesce(SVREFID, ''), CLAIMCAT, iSessionId, coalesce(PACKSIZE, ''), coalesce(SIGCODE, ''), coalesce(SIGTEXT, '')
         from V_ITEMS_SSDATA2_3 where pb_cmp_cd=ipb_cmp_cd and --op_hn=iop_hn and
         INVNO=ifn_doc_no and fn_doc_type=ifn_doc_type;
       --set error = 'SDT_BILLITEMS';
       -- Dispensing
       insert into SDT_BillDisp(PB_CMP_CD, FN_DOC_TYPE, OP_HN, OP_VT_DATE, OP_VT_NO, OP_ASGN_DATE,
        OP_ASGN_NO, DISPID, INVNO, PID, PRESCDT, DISPDT, PRESCB, ITEMCNT, CHARGEAMT, CLAIMAMT, PAID, HIS_SessionId)
       select PB_CMP_CD, FN_DOC_TYPE, OP_HN, OP_VT_DATE, OP_VT_NO, OP_ASGN_DATE,
        OP_ASGN_NO, DISPID, INVNO, PID, PRESCDT, DISPDT, coalesce(PRESCB, '0001'), ITEMCNT, coalesce(CHARGEAMT, 0), coalesce(CLAIMAMT, 0), coalesce(PAID, 0), iSessionId
        from v_bill_disp2 a where a.PB_CMP_CD=ipb_cmp_cd
             and a.InvNo=ifn_doc_no
             and a.FN_DOC_TYPE=ifn_doc_type;
       --set error = 'SDT_BillDisp';

       -- Dispensing ITEMS
       insert into SDT_BillDispItems(PB_CMP_CD, FN_DOC_TYPE, OP_HN, OP_VT_DATE, OP_VT_NO, OP_ASGN_DATE, OP_ASGN_NO, INVNO,
       DISPID, PRDCAT, HOSPDRGID, DRGID, PACKSIZE,	SIGCODE, SIGTEXT, QUANTITY, UNITPRICE, CHARGEAMT, HIS_SessionId)
       select PB_CMP_CD, FN_DOC_TYPE, OP_HN, OP_VT_DATE, OP_VT_NO, OP_ASGN_DATE, OP_ASGN_NO, INVNO,
       DISPID, PRDCAT, HOSPDRGID, DRGID, coalesce(PACKSIZE, ''),	coalesce(SIGCODE, ''), coalesce(SIGTEXT, ''), QUANTITY, UNITPRICE, CHARGEAMT, iSessionId from v_despenseditems1_2
       WHERE PB_CMP_CD=ipb_cmp_cd
           AND FN_DOC_TYPE=ifn_doc_type
           AND INVNO=ifn_doc_no;
       --set error = 'SDT_BillDispItems';
       --  OPServices
       insert into SDT_OPServices(PB_CMP_CD, FN_DOC_TYPE, OP_HN, OP_VT_DATE, OP_VT_NO, OP_ASGN_DATE, OP_ASGN_NO, INVNO, SVID, CLASSX, HCODE, PID, CAREACCOUNT, TYPESERV, TYPEIN, TYPEOUT, DTAPPOINT, SVPID, CLINIC, BEGDT, ENDDT, SVCHARGE, CLAIMCAT, OrderId, HIS_SessionId, CODESET)
       select PB_CMP_CD, FN_DOC_TYPE, OP_HN, OP_VT_DATE, OP_VT_NO, OP_ASGN_DATE, OP_ASGN_NO, INVNO, coalesce(SVID, ''), coalesce(CLASS, ''), coalesce(HCODE, ''), coalesce(PID, ''), coalesce(CAREACCOUNT, ''), '', coalesce(TYPEIN, ''), coalesce(TYPEOUT, ''), coalesce(DTAPPOINT, ''), coalesce(SVPID, ''), coalesce(CLINIC, ''), BEGDT, ENDDT, coalesce(SVCHARGE, 0), coalesce(CLAIMCAT, ''), 1, iSessionId, 'TT'
       from v_opservice_ec where pb_cmp_cd=ipb_cmp_cd and InvNo=ifn_doc_no and fn_doc_type=ifn_doc_type;-- fetch first 1 rows only;

                 insert into  SDT_OPServices(PB_CMP_CD, FN_DOC_TYPE, OP_HN, OP_VT_DATE, OP_VT_NO, OP_ASGN_DATE, OP_ASGN_NO, INVNO, SVID, CLASSX, HCODE, PID, CAREACCOUNT, TYPESERV, TYPEIN, TYPEOUT, DTAPPOINT, SVPID, CLINIC, BEGDT, ENDDT, SVCHARGE, CLAIMCAT, OrderId, HIS_SessionId)
                 select PB_CMP_CD, FN_DOC_TYPE, OP_HN, OP_VT_DATE, OP_VT_NO, OP_ASGN_DATE, OP_ASGN_NO, INVNO, coalesce(SVID, ''), coalesce(CLASS, ''), coalesce(HCODE, ''), coalesce(PID, ''), coalesce(CAREACCOUNT, ''), '', coalesce(TYPEIN, ''), coalesce(TYPEOUT, ''), coalesce(DTAPPOINT, ''), coalesce(SVPID, ''), coalesce(CLINIC, ''), BEGDT, ENDDT, coalesce(SVCHARGE, 0), coalesce(CLAIMCAT, ''), 2, iSessionId
                              from v_opservice_xr where pb_cmp_cd=ipb_cmp_cd and InvNo=ifn_doc_no and fn_doc_type=ifn_doc_type;

                 insert into  SDT_OPServices(PB_CMP_CD, FN_DOC_TYPE, OP_HN, OP_VT_DATE, OP_VT_NO, OP_ASGN_DATE, OP_ASGN_NO, INVNO, SVID, CLASSX, HCODE, PID, CAREACCOUNT, TYPESERV, TYPEIN, TYPEOUT, DTAPPOINT, SVPID, CLINIC, BEGDT, ENDDT, SVCHARGE, CLAIMCAT, OrderId, HIS_SessionId)
                 select PB_CMP_CD, FN_DOC_TYPE, OP_HN, OP_VT_DATE, OP_VT_NO, OP_ASGN_DATE, OP_ASGN_NO, INVNO, coalesce(SVID, ''), coalesce(CLASS, ''), coalesce(HCODE, ''), coalesce(PID, ''), coalesce(CAREACCOUNT, ''), '', coalesce(TYPEIN, ''), coalesce(TYPEOUT, ''), coalesce(DTAPPOINT, ''), coalesce(SVPID, ''), coalesce(CLINIC, ''), BEGDT, ENDDT, coalesce(SVCHARGE, 0), coalesce(CLAIMCAT, ''), 3, iSessionId
                              from v_opservice_lb where pb_cmp_cd=ipb_cmp_cd and InvNo=ifn_doc_no and fn_doc_type=ifn_doc_type;

                 insert into  SDT_OPServices(PB_CMP_CD, FN_DOC_TYPE, OP_HN, OP_VT_DATE, OP_VT_NO, OP_ASGN_DATE, OP_ASGN_NO, INVNO, SVID, CLASSX, HCODE, PID, CAREACCOUNT, TYPESERV, TYPEIN, TYPEOUT, DTAPPOINT, SVPID, CLINIC, BEGDT, ENDDT, SVCHARGE, CLAIMCAT, OrderId, HIS_SessionId)
                 select PB_CMP_CD, FN_DOC_TYPE, OP_HN, OP_VT_DATE, OP_VT_NO, OP_ASGN_DATE, OP_ASGN_NO, INVNO, coalesce(SVID, ''), coalesce(CLASS, ''), coalesce(HCODE, ''), coalesce(PID, ''), coalesce(CAREACCOUNT, ''), '', coalesce(TYPEIN, ''), coalesce(TYPEOUT, ''), coalesce(DTAPPOINT, ''), coalesce(SVPID, ''), coalesce(CLINIC, ''), BEGDT, ENDDT, coalesce(SVCHARGE, 0), coalesce(CLAIMCAT, ''), 4, iSessionId
                              from v_opservice_or1 where pb_cmp_cd=ipb_cmp_cd and InvNo=ifn_doc_no and fn_doc_type=ifn_doc_type;

       insert into SDT_OPDx(PB_CMP_CD, FN_DOC_TYPE, OP_HN, OP_VT_DATE, OP_VT_NO, OP_ASGN_DATE, OP_ASGN_NO, INVNO, CLASSX, SL, SVID, CODESET, CODE, DESC, HIS_SessionId)
       --select PB_CMP_CD, FN_DOC_TYPE, OP_HN, OP_VT_DATE, OP_VT_NO, OP_ASGN_DATE, OP_ASGN_NO, INVNO, coalesce(CLASS, ''), ROW_NUMBER() OVER () as ls, coalesce(SVID, ''), coalesce(CODESET, ''), coalesce(CODE, ''), coalesce(DESC, ''), iSessionId
       select PB_CMP_CD, FN_DOC_TYPE, OP_HN, OP_VT_DATE, OP_VT_NO, OP_ASGN_DATE, OP_ASGN_NO, INVNO, coalesce(CLASS, ''), ROW_NUMBER() OVER () as ls, coalesce(SVID, ''), 'IT', coalesce(CODE, ''), coalesce(DESC, ''), iSessionId
                              from v_opdx where pb_cmp_cd=ipb_cmp_cd and InvNo=ifn_doc_no and fn_doc_type=ifn_doc_type;
       --set error = 'SDT_OPDx 10';
       insert into SDT_OPDx(PB_CMP_CD, FN_DOC_TYPE, OP_HN, OP_VT_DATE, OP_VT_NO, OP_ASGN_DATE, OP_ASGN_NO, INVNO, CLASSX, SL, SVID, CODESET, CODE, DESC, HIS_SessionId)
       select PB_CMP_CD, FN_DOC_TYPE, OP_HN, OP_VT_DATE, OP_VT_NO, OP_ASGN_DATE, OP_ASGN_NO, INVNO, coalesce(CLASS, ''), ROW_NUMBER() OVER () as ls, coalesce(SVID, ''), 'IN', coalesce(CODE, ''), coalesce(DESC, ''), iSessionId
                                            from v_opdx_or where pb_cmp_cd=ipb_cmp_cd and InvNo=ifn_doc_no and fn_doc_type=ifn_doc_type;
       --set error = 'SDT_OPDx 9';
end


select * from XRM_PRI

select * from SDT_BILLTRAN where pb_cmp_cd='2'

UPDATE SDT_BILLTRAN SET HN_LOCAL=@HN_LOCAL,
    PFX=@PFX,
    OP_NAME=@OP_NAME,
    OP_SNAME=@OP_SNAME,
    HCODE=@HCODE,
    BILLNO=@BILLNO,
    PID=@PID,
    HMAIN=@HMAIN,
    HN=@HN,
    PB_USER_LAST=PB_USER_NOW,
    PB_USER_NOW='UPDATE' whsere ID=@ID
    
select * from opm_pt_local where pb_cmp_cd='2' and op_hn_local='2018003204';
    
select * from FNT_RECEPT_HEAD where pb_cmp_cd='2' and op_hn='2018056694' and op_vt_date='2018-06-04';

select * from FNT_RECEPT_HEAD where pb_cmp_cd='2' and op_hn='2018056694' and op_vt_date='2018-06-03';

select * from FNT_RECEPT_HEAD where idx_hno=6154423;

update FNT_RECEPT_HEAD set ar_cd='470052' where idx_hno=6154423;


select * from OPT_VITALSIGN

select * from syscat.views where viewname='V_FIN_IP_SEARCH_RPT2_3';

CREATE view v_fin_ip_search_rpt2_3
AS
SELECT
    --IP_ADM_DATE,
    distinct
    ip_cmp_cd,
    ip_an,
    op_hn,
    op_hn_local,
    ptname,
    show_sts,
    --fn_pay,
    --fn_disc_amt,
    --fn_paid_amt,
    --(fn_pay-fn_disc_amt-fn_paid_amt) AS Arrears,
    ip_dischr_sts_cd,
    ip_adn_to_ward_des,
    fn_trn_date
FROM v_fin_ip_search_rpt2_2


select * from syscat.views where viewname='V_FIN_IP_SEARCH_RPT2_2';

CREATE view v_fin_ip_search_rpt2_2
    (
        IP_ADM_DATE,
        ip_cmp_cd,
        ip_an,
        op_hn,
        op_hn_local,
        ptname,
        show_sts,
        fn_pay,
        fn_disc_amt,
        fn_paid_amt,
        ip_dischr_sts_cd,
        ip_adn_to_ward_des,
        fn_trn_date
    ) AS
SELECT
    a.IP_ADM_DATE,
    a.ip_cmp_cd,
    a.ip_an,
    a.op_hn,
    f.op_hn_local,
    (c.pb_pfx_des||' '||c.op_name||' '||c.op_sname) AS ptname,
    a.show_sts,
    round( (
    CASE
        WHEN sum(g.fn_amt+g.fn_servchr_amt-g.fn_disc_amt) is null
        THEN 0
        ELSE sum(g.fn_amt+g.fn_servchr_amt-g.fn_disc_amt)
    END
    ), 0) AS fn_pay,
    (
    SELECT
        (
        CASE
            WHEN (sum(FNT_RECEPT_DETAIL.fn_disc_amt) is null)
            THEN 0.00
            ELSE sum(FNT_RECEPT_DETAIL.fn_disc_amt)
        END
        )
    FROM fnt_recept_head
    LEFT JOIN
        FNT_RECEPT_DETAIL ON (FNT_RECEPT_DETAIL.pb_cmp_cd=fnt_recept_head.pb_cmp_cd
        AND FNT_RECEPT_DETAIL.fn_doc_type=fnt_recept_head.fn_doc_type
        AND FNT_RECEPT_DETAIL.fn_doc_no=fnt_recept_head.fn_doc_no
        AND fnt_recept_head.fn_pay_sts<>'CANCEL' )
    WHERE fnt_recept_head.PB_CMP_CD=g.PB_CMP_CD
        AND fnt_recept_head.IP_AN=g.ip_an
        AND fnt_recept_head.FN_DOC_TYPE<>'006'
    ) AS fn_disc_amt,
    (
    SELECT
        (
        CASE
            WHEN (sum(FNT_RECEPT_DETAIL.fn_paid_amt) is null)
            THEN 0.00
            ELSE sum(FNT_RECEPT_DETAIL.fn_paid_amt)
        END
        )
    FROM fnt_recept_head
    LEFT JOIN
        FNT_RECEPT_DETAIL ON (FNT_RECEPT_DETAIL.pb_cmp_cd=fnt_recept_head.pb_cmp_cd
        AND FNT_RECEPT_DETAIL.fn_doc_type=fnt_recept_head.fn_doc_type
        AND FNT_RECEPT_DETAIL.fn_doc_no=fnt_recept_head.fn_doc_no
        AND fnt_recept_head.fn_pay_sts<>'CANCEL')
    WHERE fnt_recept_head.PB_CMP_CD=g.PB_CMP_CD
        AND fnt_recept_head.IP_AN=g.ip_an
        AND fnt_recept_head.FN_DOC_TYPE<>'006'
    ) AS fn_paid_amt,
    a.ip_dischr_sts_cd,
    l.ip_ward_des,
    g.fn_trn_date
FROM ipt_visit a
LEFT JOIN
    fnt_ip_keep g ON(g.pb_cmp_cd=a.ip_cmp_cd
    AND g.ip_an=a.ip_an)
LEFT JOIN
    fnt_head_deposit z ON(z.op_hn=a.op_hn
    AND z.ip_an=a.ip_an
    AND a.IP_CMP_CD=z.pb_cmp_cd
    AND z.fn_deposit_sts='')
INNER JOIN
    opm_pt_local f ON (f.pb_cmp_cd=a.ip_cmp_cd
    AND f.op_hn=a.op_hn)
INNER JOIN
    opm_pt c ON(a.op_hn=c.op_hn)
LEFT JOIN
    emm_employee v ON(v.em_cmp_cd=a.ip_att_dr1_cmp_cd
    AND v.em_cd=a.ip_att_dr1 )
LEFT JOIN
    ipm_ward l ON (l.pb_cmp_cd=a.IP_CMP_CD
    AND l.ip_ward_cd=a.IP_ADM_TO_WARD)
GROUP BY a.IP_ADM_DATE,
    a.ip_cmp_cd,
    a.ip_an,
    a.op_hn,
    f.op_hn_local,
    a.op_vt_no,
    a.op_vt_date,
    a.OP_ASGN_DATE,
    a.OP_ASGN_NO,
    c.pb_pfx_des,
    c.op_name,
    c.op_sname,
    g.pb_cmp_cd,
    g.ip_an,
    a.fn_pay_cd,
    a.show_sts,
    a.ip_dischr_sts_cd,
    z.fn_deposit_no,
    v.pb_pfx_des,
    a.ip_adm_to_rm,
    l.ip_ward_des,
    g.fn_trn_date

select * from PBM_CMP;

select * from OPM_PT;

select * from FNT_RECEPT_HEAD where pb_cmp_cd='17' and --op_vt_date between '2018-04-01' and '2018-05-30' and
ip_an='2009000040';


select * from FNT_RECEPT_HEAD where pb_cmp_cd='17' and fn_doc_no='2010000110';

select * from FNT_RECEPT_DETAIL where pb_cmp_cd='17' and fn_doc_no='2010000110';

drop view v_shl_detail;

create view v_shl_detail
as
select a.pb_cmp_cd, a.fn_doc_date, (f.op_name||'  '||f.op_sname) as ptname, g.op_hn_local, a.IP_AN, a.FN_DOC_NO, a.FN_DOC_TYPE,
c.pb_req_no, c.pb_req_cd, d.sv_grp_cd, d.sv_des, e.fn_desthi, c.fn_cd, b.fn_pay, a.FN_PAY_STS
from FNT_RECEPT_HEAD a
left join FNT_RECEPT_DETAIL_ipd b on (a.pb_cmp_cd=b.pb_cmp_cd and a.fn_doc_no=b.fn_doc_no and a.FN_DOC_TYPE=b.fn_doc_type)
left join FNT_IP_KEEP c on (c.pb_cmp_cd=a.pb_cmp_cd and c.recno=b.ref_rec_no)
left join SVM_CODE d on (c.pb_req_cd=d.sv_cd)
left join FNM_CODE e on (c.fn_cd=e.fn_cd)
left join OPM_PT f on (f.op_hn=a.op_hn)
left join OPM_PT_LOCAL g on (g.op_hn=a.op_hn and g.pb_cmp_cd=a.pb_cmp_cd)

select * from v_shl_detail
where pb_cmp_cd='17' and fn_doc_date between '2018-04-01' and '2018-04-30' where ;

select * from FNT_RECEPT_HEAD

select * from OPM_PT

select * from  FNM_CODE

select * from FNT_RECEPT_DETAIL_ipd b where pb_cmp_cd='17' and fn_doc_no='2010000858';

where pb_cmp_cd='17' and fn_doc_date between '2018-04-01' and '2018-04-30';

select * from SVM_CODE

select * from SVM_GRP

select * from SVM_PRI

select a.pb_req_no, a.pb_req_cd, b.sv_grp_cd, b.sv_des, a.fn_cd  from FNT_IP_KEEP a
left join SVM_CODE b on (a.pb_req_cd=b.sv_cd)
where recno in (2435940, 2249810);

select * from

select * from fnt_ip_keep where recno=1449263;

select * from SDT_BILLITEMS


select PB_CMP_CD, FN_DOC_TYPE, OP_HN, OP_VT_DATE, OP_VT_NO, OP_ASGN_DATE, OP_ASGN_NO, INVNO,
         SVDATE, BILLMUAD, coalesce(LCCODE, ''), coalesce(STDCODE, ''), coalesce(DESC, ''), QTY, UP, CHARGEAMT, CLAIMUP, CHARGEAMOUNT, coalesce(SVREFID, ''), CLAIMCAT, coalesce(PACKSIZE, ''), coalesce(SIGCODE, ''), coalesce(SIGTEXT, '')
         from V_ITEMS_SSDATA2_3 where pb_cmp_cd='16' and --op_hn=iop_hn and
         INVNO='2018000001' and fn_doc_type='001';
         
select * from syscat.views where viewname='V_ITEMS_SSDATA2_3';

create view V_ITEMS_SSDATA2_3
as
select a.PB_CMP_CD,
    a.FN_DOC_TYPE,
    a.OP_HN,
    a.OP_VT_DATE,
    a.OP_VT_NO,
    a.OP_ASGN_DATE,
    a.OP_ASGN_NO,
    a.INVNO,
    a.SVDATE,
    a.BILLMUAD,
    a.LCCODE,
    a.STDCODE,
    a.DESC,
    sum(a.QTY) as QTY,
    a.UP,
    sum(a.CHARGEAMT) as CHARGEAMT,
    a.CLAIMUP,
    sum(a.CHARGEAMOUNT) as CHARGEAMOUNT,
    --(case a.PHAR when '1' then f_req_no_nhso61_1(a.PB_CMP_CD, a.OP_HN, a.OP_VT_DATE, a.OP_VT_NO, a.OP_ASGN_DATE, a.OP_ASGN_NO, a.LCCODE) else '' end) as SvRefId,
    (case a.PHAR when '1' then a.pb_req_no else '' end) as SvRefId,
    (case a.PHAR when '1' then (select PH_UNIT_DES from PHT_ODREQ where pb_cmp_cd=a.pb_cmp_cd and ph_doc_type='PAYOPD' and ph_doc_no=a.pb_req_no and ph_drug_cd=a.pb_req_cd)
    else '' end) as Packsize,
    (case a.PHAR when '1' then (select PH_DIR_CD from PHT_ODREQ where pb_cmp_cd=a.pb_cmp_cd and ph_doc_type='PAYOPD' and ph_doc_no=a.pb_req_no and ph_drug_cd=a.pb_req_cd)
    else '' end) as sigCode,
    (case a.PHAR when '1' then (select PH_DIR_DES from PHT_ODREQ where pb_cmp_cd=a.pb_cmp_cd and ph_doc_type='PAYOPD' and ph_doc_no=a.pb_req_no and ph_drug_cd=a.pb_req_cd)
    else '' end) as sigText,
    a.CLAIMCAT
from V_ITEMS_SSDATA1_3 a
--inner join
   --PHT_ODREQ b on (b.pb_cmp_cd=a.PB_CMP_CD and b.ph_doc_type='PAYOPD' and b.ph_doc_no=a.pb_req_no and b.ph_drug_cd=a.pb_req_cd)
--where pb_cmp_cd='1' and InvNo='2017000100' and FN_DOC_TYPE='003'
group by
 a.PB_CMP_CD,
    a.FN_DOC_TYPE,
    a.OP_HN,
    a.OP_VT_DATE,
    a.OP_VT_NO,
    a.OP_ASGN_DATE,
    a.OP_ASGN_NO,
    a.INVNO,
    a.SVDATE,
    a.BILLMUAD,
    a.LCCODE,
    a.STDCODE,
    a.DESC,
    a.UP,
    a.CLAIMUP,
    a.PHAR,
    a.CLAIMCAT,
    a.pb_req_no,
    a.pb_req_cd


select * from search_old_hn_mtc5_1 where pb_cmp_cd='1' and op_hn='2017000001';

select * from syscat.procedures where procname='GENARATE_NHSO_FULL';

CREATE PROCEDURE GENARATE_NHSO_FULL(IN IN_COMPANY VARCHAR(20), out nhso_no integer)
LANGUAGE SQL
BEGIN
  --declare outx int default 0;
  set nhso_no = (select NHSO_SessionId from SDM_SESSION where pb_cmp_cd=IN_COMPANY);
  --set nhso_no = outx;
  update SDM_SESSION set NHSO_SessionId=NHSO_SessionId+1 where pb_cmp_cd=IN_COMPANY;
end

select * from SDM_SESSION


insert into SDM_SESSION(pb_cmp_cd, nhso_sessionid, pb_now)values('2', 1, current timestamp);
insert into SDM_SESSION(pb_cmp_cd, nhso_sessionid, pb_now)values('3', 1, current timestamp);
insert into SDM_SESSION(pb_cmp_cd, nhso_sessionid, pb_now)values('5', 1, current timestamp);
insert into SDM_SESSION(pb_cmp_cd, nhso_sessionid, pb_now)values('6', 1, current timestamp);
insert into SDM_SESSION(pb_cmp_cd, nhso_sessionid, pb_now)values('7', 1, current timestamp);
insert into SDM_SESSION(pb_cmp_cd, nhso_sessionid, pb_now)values('8', 1, current timestamp);
insert into SDM_SESSION(pb_cmp_cd, nhso_sessionid, pb_now)values('9', 1, current timestamp);
insert into SDM_SESSION(pb_cmp_cd, nhso_sessionid, pb_now)values('10', 1, current timestamp);
insert into SDM_SESSION(pb_cmp_cd, nhso_sessionid, pb_now)values('11', 1, current timestamp);
insert into SDM_SESSION(pb_cmp_cd, nhso_sessionid, pb_now)values('12', 1, current timestamp);
insert into SDM_SESSION(pb_cmp_cd, nhso_sessionid, pb_now)values('13', 1, current timestamp);
insert into SDM_SESSION(pb_cmp_cd, nhso_sessionid, pb_now)values('14', 1, current timestamp);
insert into SDM_SESSION(pb_cmp_cd, nhso_sessionid, pb_now)values('15', 1, current timestamp);
insert into SDM_SESSION(pb_cmp_cd, nhso_sessionid, pb_now)values('16', 1, current timestamp);
insert into SDM_SESSION(pb_cmp_cd, nhso_sessionid, pb_now)values('17', 1, current timestamp);
insert into SDM_SESSION(pb_cmp_cd, nhso_sessionid, pb_now)values('18', 1, current timestamp);
insert into SDM_SESSION(pb_cmp_cd, nhso_sessionid, pb_now)values('19', 1, current timestamp);
insert into SDM_SESSION(pb_cmp_cd, nhso_sessionid, pb_now)values('20', 1, current timestamp);
insert into SDM_SESSION(pb_cmp_cd, nhso_sessionid, pb_now)values('21', 1, current timestamp);
insert into SDM_SESSION(pb_cmp_cd, nhso_sessionid, pb_now)values('22', 1, current timestamp);
insert into SDM_SESSION(pb_cmp_cd, nhso_sessionid, pb_now)values('23', 1, current timestamp);
insert into SDM_SESSION(pb_cmp_cd, nhso_sessionid, pb_now)values('24', 1, current timestamp);
insert into SDM_SESSION(pb_cmp_cd, nhso_sessionid, pb_now)values('25', 1, current timestamp);
insert into SDM_SESSION(pb_cmp_cd, nhso_sessionid, pb_now)values('26', 1, current timestamp);
insert into SDM_SESSION(pb_cmp_cd, nhso_sessionid, pb_now)values('27', 1, current timestamp);
insert into SDM_SESSION(pb_cmp_cd, nhso_sessionid, pb_now)values('28', 1, current timestamp);
insert into SDM_SESSION(pb_cmp_cd, nhso_sessionid, pb_now)values('29', 1, current timestamp);
insert into SDM_SESSION(pb_cmp_cd, nhso_sessionid, pb_now)values('30', 1, current timestamp);
insert into SDM_SESSION(pb_cmp_cd, nhso_sessionid, pb_now)values('31', 1, current timestamp);
insert into SDM_SESSION(pb_cmp_cd, nhso_sessionid, pb_now)values('32', 1, current timestamp);
insert into SDM_SESSION(pb_cmp_cd, nhso_sessionid, pb_now)values('33', 1, current timestamp);
insert into SDM_SESSION(pb_cmp_cd, nhso_sessionid, pb_now)values('34', 1, current timestamp);
insert into SDM_SESSION(pb_cmp_cd, nhso_sessionid, pb_now)values('35', 1, current timestamp);
insert into SDM_SESSION(pb_cmp_cd, nhso_sessionid, pb_now)values('36', 1, current timestamp);
insert into SDM_SESSION(pb_cmp_cd, nhso_sessionid, pb_now)values('37', 1, current timestamp);
insert into SDM_SESSION(pb_cmp_cd, nhso_sessionid, pb_now)values('38', 1, current timestamp);
insert into SDM_SESSION(pb_cmp_cd, nhso_sessionid, pb_now)values('39', 1, current timestamp);
insert into SDM_SESSION(pb_cmp_cd, nhso_sessionid, pb_now)values('40', 1, current timestamp);
insert into SDM_SESSION(pb_cmp_cd, nhso_sessionid, pb_now)values('41', 1, current timestamp);
insert into SDM_SESSION(pb_cmp_cd, nhso_sessionid, pb_now)values('42', 1, current timestamp);
insert into SDM_SESSION(pb_cmp_cd, nhso_sessionid, pb_now)values('43', 1, current timestamp);
insert into SDM_SESSION(pb_cmp_cd, nhso_sessionid, pb_now)values('44', 1, current timestamp);
insert into SDM_SESSION(pb_cmp_cd, nhso_sessionid, pb_now)values('45', 1, current timestamp);
insert into SDM_SESSION(pb_cmp_cd, nhso_sessionid, pb_now)values('46', 1, current timestamp);
insert into SDM_SESSION(pb_cmp_cd, nhso_sessionid, pb_now)values('47', 1, current timestamp);
insert into SDM_SESSION(pb_cmp_cd, nhso_sessionid, pb_now)values('48', 1, current timestamp);
insert into SDM_SESSION(pb_cmp_cd, nhso_sessionid, pb_now)values('49', 1, current timestamp);
insert into SDM_SESSION(pb_cmp_cd, nhso_sessionid, pb_now)values('50', 1, current timestamp);



select * from PBM_CMP



select * from SDT_BILLTRAN

alter table SDT_BILLTRAN add op_dx varchar(20) default '';
alter table SDT_BILLTRAN add op_drug_dx varchar(20) default '';

create table

select * from SDM_DX

select * from SDT_BILLTRAN where op_drug_dx<>'';


create function fDx(dx varchar(20))
returns varchar(255)
LANGUAGE SQL
BEGIN ATOMIC
  declare result varchar(255) default '';
  set result = (select description from SDM_DX where code=dx);
  return result;
end

select fDx('010') from opm_pt where op_hn='2018000101';

select * from opt_visit where pb_cmp_cd='50' order by op_hn desc -- and op_hn='2018000652';

2018063679

select * from opm_pt;


select timestampdiff(256, char(current timestamp-op_birth)) from opm_pt where op_hn='2018000001';

create function f_bmi(weigth double, height double)
returns double
LANGUAGE SQL
BEGIN ATOMIC
  declare bmi double default 0;
  if (weigth<=0) then
    return 0;
  end if;
  if (height<=0) then
    return 0;
  end if;
  return round((weigth / (height/100)*(height/100)), 2);
end

select * from OPT_VITALSIGN where pb_cmp_cd='1' and op_vt_date='2018-05-01';


select * from OPT_VITALSIGN;

select id, op_blood_systolic, op_blood_diastolic, op_pulse  from OPT_VITALSIGN where pb_cmp_cd='1' and op_hn='2013101012' order by op_measure_datetime asc;


select id, op_blood_systolic, op_blood_diastolic, op_pulse  from OPT_VITALSIGN where pb_cmp_cd='1' and op_hn='2013101012' order by op_measure_datetime desc;

SELECT FIRST 10 * FROM opm_pt;

SELECT * FROM opm_pt;

SELECT op_ckup_emp FROM opt_visit;

SELECT * FROM opt_visit where pb_cmp_cd='50' and op_vt_date='2018-01-25';

drop view V_infor_pe;

create view V_infor_pe
as
select a.PB_CMP_CD as CompanyCode, c.op_hn_local as LocalHispitalNumber, c.op_hn as HispitalNumber,
d.pb_cmp_des as CompanyDescription, --a.op_ckup_emp_cd as Employee_no,
b.op_name||'  '||b.op_sname as PatientName,
(case when b.op_sex='ชาย' then 'M' else 'F' end) as sex, timestampdiff(256, char(current timestamp-op_birth)) as ages,
a.OP_WEIGHT as weight, a.OP_HIGHT as height, f_bmi(a.OP_WEIGHT, a.OP_HIGHT) as BMI, a.OP_BLD_DN as Diastolic1, a.OP_BLD_UP as Systolic1, a.OP_PULSE  as Pulse1,
0 as Diastolic2, 0 as Systolic2, 0 as Pulse2, 0 as Diastolic3, 0 as Systolic3, 0 as Pulse3
from opt_visit a
left join opm_pt b on (a.op_hn=b.op_hn)
left join opm_pt_local c on (c.pb_cmp_cd=a.pb_cmp_cd and c.op_hn=a.op_hn)
left join pbm_cmp d on (d.pb_cmp_cd=a.pb_cmp_cd)



select op_hn from opm_pt_local where pb_cmp_cd='1' and op_hn_local='2018000001';

select op_hn as "LocalHospitalNumber" from opm_pt_local where pb_cmp_cd='1' and op_hn_local='2018000001';

select * from V_infor_pe where CompanyCode='1' and HispitalNumber='2018000001';

select * from OPT_VITALSIGN

where

select * from pbm_cmp;

select * from syscat.views where viewname='V_PROCESS_CHECKUP';

select * from process_checkup

CREATE view v_process_checkup AS
SELECT
    ID,
    Code1,
    Code2,
    HN,
    PTName,
    AR_CODE,
    Company,
    register_date,
    CASE
        WHEN status='1'
        THEN 'ยังไม่ได้รับ'
        WHEN status='2'
        THEN 'รับแล้ว'
        WHEN status='3'
        THEN 'รับแล้วหาเล่มไม่เจอ'
    END AS sts,
    status,
    now
FROM process_checkup


select * from opm_pt


select * from OPM_PT_local where op_hn_local='2018013847' and pb_cmp_cd='1';

select * from FNT_RECEPT_HEAD where pb_cmp_cd='1' and op_hn='2018036021' and op_vt_date='2018-05-11' and fn_pay_sts<>'CANCEL';

