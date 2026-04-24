create table sdm_session(
       ID bigint GENERATED ALWAYS AS IDENTITY(START WITH 1, INCREMENT BY 1, NO CACHE) primary key,
       sess int not null default 0
)

select * from SDT_OPSERVICES where pb_cmp_cd='1' and invno='2018008139';

select PB_CMP_CD, FN_DOC_TYPE, OP_HN, OP_VT_DATE, OP_VT_NO, OP_ASGN_DATE, OP_ASGN_NO, INVNO, coalesce(SVID, ''), coalesce(CLASS, ''), coalesce(HCODE, ''), coalesce(PID, ''), coalesce(CAREACCOUNT, ''), '', coalesce(TYPEIN, ''), coalesce(TYPEOUT, ''), coalesce(DTAPPOINT, ''), coalesce(SVPID, ''), coalesce(CLINIC, ''), BEGDT, ENDDT, coalesce(SVCHARGE, 0), coalesce(CLAIMCAT, ''), 3 --, iSessionId
                              from v_opservice_lb where pb_cmp_cd='1' and InvNo='2018008139' and fn_doc_type='003';

--drop  procedure p_insert_BILLTRAN;
--create procedure p_insert_BILLTRAN(in ipb_cmp_cd varchar(20) , in iop_hn varchar(20), in ifn_doc_no varchar(20), in ifn_doc_type varchar(20), in iSessionId varchar(20))
create procedure p_insert_BILLTRAN(in ipb_cmp_cd varchar(20), in ifn_doc_no varchar(20), in ifn_doc_type varchar(20), in iSessionId varchar(20))
LANGUAGE SQL
BEGIN NOT ATOMIC
--   TRAN
     declare charge double default 0;
     declare icd10_check varchar(20) default '';
     --declare error varchar(1000) default '';
     --DECLARE ID INTEGER ;
     --DECLARE SQLCODE INTEGER DEFAULT 0 ;
     --SAVEPOINT BEFORE_UPDATES ON ROLLBACK RETAIN CURSORS;

     --declare exit handler for sqlexception
--     begin
--       rollback;
--       --return -2;
--       set error = MESSAGE_TEXT||'  Error message p_insert_billtran - '||error;
--       SIGNAL SQLSTATE '80001' SET MESSAGE_TEXT=error;
--     end;

     set icd10_check = (select PB_CMP_CD from v_opdx where pb_cmp_cd=ipb_cmp_cd and InvNo=ifn_doc_no and fn_doc_type=ifn_doc_type fetch first 1 rows only);
     if (icd10_check is null or icd10_check='') then
        return -1;
        --SIGNAL SQLSTATE '80002' SET MESSAGE_TEXT='No ICD 10';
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
       --set error = 'SDT_BILLTRAN';
--   TRAN ITEMS
       insert into SDT_BILLITEMS (PB_CMP_CD, FN_DOC_TYPE, OP_HN, OP_VT_DATE, OP_VT_NO, OP_ASGN_DATE, OP_ASGN_NO, INVNO,
         SVDATE, BILLMUAD, LCCODE, STDCODE, DESC, QTY, UP, CHARGEAMT, CLAIMUP, CHARGEAMOUNT, SVREFID, CLAIMCAT, HIS_SessionId, PACKSIZE, SIGCODE, SIGTEXT)
       select PB_CMP_CD, FN_DOC_TYPE, OP_HN, OP_VT_DATE, OP_VT_NO, OP_ASGN_DATE, OP_ASGN_NO, INVNO,
         SVDATE, BILLMUAD, coalesce(LCCODE, ''), coalesce(STDCODE, ''), coalesce(DESC, ''), QTY, UP, CHARGEAMT, CLAIMUP, CHARGEAMOUNT, coalesce(SVREFID, ''), CLAIMCAT, iSessionId, coalesce(PACKSIZE, ''), coalesce(SIGCODE, ''), coalesce(SIGTEXT, '')
         from V_ITEMS_SSDATA2_2 where pb_cmp_cd=ipb_cmp_cd and --op_hn=iop_hn and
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
       DISPID, PRDCAT, HOSPDRGID, DRGID, PACKSIZE,	SIGCODE, SIGTEXT, QUANTITY, UNITPRICE, CHARGEAMT, iSessionId from v_despenseditems1_1
       WHERE PB_CMP_CD=ipb_cmp_cd
           AND FN_DOC_TYPE=ifn_doc_type
           AND INVNO=ifn_doc_no;
       --set error = 'SDT_BillDispItems';
       --  OPServices
       insert into SDT_OPServices(PB_CMP_CD, FN_DOC_TYPE, OP_HN, OP_VT_DATE, OP_VT_NO, OP_ASGN_DATE, OP_ASGN_NO, INVNO, SVID, CLASSX, HCODE, PID, CAREACCOUNT, TYPESERV, TYPEIN, TYPEOUT, DTAPPOINT, SVPID, CLINIC, BEGDT, ENDDT, SVCHARGE, CLAIMCAT, OrderId, HIS_SessionId, CODESET)
       select PB_CMP_CD, FN_DOC_TYPE, OP_HN, OP_VT_DATE, OP_VT_NO, OP_ASGN_DATE, OP_ASGN_NO, INVNO, coalesce(SVID, ''), coalesce(CLASS, ''), coalesce(HCODE, ''), coalesce(PID, ''), coalesce(CAREACCOUNT, ''), '', coalesce(TYPEIN, ''), coalesce(TYPEOUT, ''), coalesce(DTAPPOINT, ''), coalesce(SVPID, ''), coalesce(CLINIC, ''), BEGDT, ENDDT, coalesce(SVCHARGE, 0), coalesce(CLAIMCAT, ''), 1, iSessionId, 'TT'
       from v_opservice_ec where pb_cmp_cd=ipb_cmp_cd and InvNo=ifn_doc_no and fn_doc_type=ifn_doc_type;-- fetch first 1 rows only;
       --set error = 'SDT_OPServices';
       --set charge = (select SVCHARGE from v_opservice_xr where pb_cmp_cd=ipb_cmp_cd and InvNo=ifn_doc_no and fn_doc_type=ifn_doc_type fetch first 1 rows only);
       --if (not charge is null) then
       --       if (charge>0) then
                 insert into  SDT_OPServices(PB_CMP_CD, FN_DOC_TYPE, OP_HN, OP_VT_DATE, OP_VT_NO, OP_ASGN_DATE, OP_ASGN_NO, INVNO, SVID, CLASSX, HCODE, PID, CAREACCOUNT, TYPESERV, TYPEIN, TYPEOUT, DTAPPOINT, SVPID, CLINIC, BEGDT, ENDDT, SVCHARGE, CLAIMCAT, OrderId, HIS_SessionId)
                 select PB_CMP_CD, FN_DOC_TYPE, OP_HN, OP_VT_DATE, OP_VT_NO, OP_ASGN_DATE, OP_ASGN_NO, INVNO, coalesce(SVID, ''), coalesce(CLASS, ''), coalesce(HCODE, ''), coalesce(PID, ''), coalesce(CAREACCOUNT, ''), '', coalesce(TYPEIN, ''), coalesce(TYPEOUT, ''), coalesce(DTAPPOINT, ''), coalesce(SVPID, ''), coalesce(CLINIC, ''), BEGDT, ENDDT, coalesce(SVCHARGE, 0), coalesce(CLAIMCAT, ''), 2, iSessionId
                              from v_opservice_xr where pb_cmp_cd=ipb_cmp_cd and InvNo=ifn_doc_no and fn_doc_type=ifn_doc_type;
                 --set error = 'SDT_OPServices -- 2';
       --       end if;
       --end if;
       --set charge = (select SVCHARGE from v_opservice_lb where pb_cmp_cd=ipb_cmp_cd and InvNo=ifn_doc_no and fn_doc_type=ifn_doc_type fetch first 1 rows only);
       --if (not charge is null) then
       --       if (charge>0) then
                 insert into  SDT_OPServices(PB_CMP_CD, FN_DOC_TYPE, OP_HN, OP_VT_DATE, OP_VT_NO, OP_ASGN_DATE, OP_ASGN_NO, INVNO, SVID, CLASSX, HCODE, PID, CAREACCOUNT, TYPESERV, TYPEIN, TYPEOUT, DTAPPOINT, SVPID, CLINIC, BEGDT, ENDDT, SVCHARGE, CLAIMCAT, OrderId, HIS_SessionId)
                 select PB_CMP_CD, FN_DOC_TYPE, OP_HN, OP_VT_DATE, OP_VT_NO, OP_ASGN_DATE, OP_ASGN_NO, INVNO, coalesce(SVID, ''), coalesce(CLASS, ''), coalesce(HCODE, ''), coalesce(PID, ''), coalesce(CAREACCOUNT, ''), '', coalesce(TYPEIN, ''), coalesce(TYPEOUT, ''), coalesce(DTAPPOINT, ''), coalesce(SVPID, ''), coalesce(CLINIC, ''), BEGDT, ENDDT, coalesce(SVCHARGE, 0), coalesce(CLAIMCAT, ''), 3, iSessionId
                              from v_opservice_lb where pb_cmp_cd=ipb_cmp_cd and InvNo=ifn_doc_no and fn_doc_type=ifn_doc_type;
                 --set error = 'SDT_OPServices -- 3';
       --       end if;
       --end if;
       --set charge = (select SVCHARGE from v_opservice_or where pb_cmp_cd=ipb_cmp_cd and InvNo=ifn_doc_no and fn_doc_type=ifn_doc_type fetch first 1 rows only);
       --if (not charge is null) then
       --       if (charge>0) then
                 insert into  SDT_OPServices(PB_CMP_CD, FN_DOC_TYPE, OP_HN, OP_VT_DATE, OP_VT_NO, OP_ASGN_DATE, OP_ASGN_NO, INVNO, SVID, CLASSX, HCODE, PID, CAREACCOUNT, TYPESERV, TYPEIN, TYPEOUT, DTAPPOINT, SVPID, CLINIC, BEGDT, ENDDT, SVCHARGE, CLAIMCAT, OrderId, HIS_SessionId)
                 select PB_CMP_CD, FN_DOC_TYPE, OP_HN, OP_VT_DATE, OP_VT_NO, OP_ASGN_DATE, OP_ASGN_NO, INVNO, coalesce(SVID, ''), coalesce(CLASS, ''), coalesce(HCODE, ''), coalesce(PID, ''), coalesce(CAREACCOUNT, ''), '', coalesce(TYPEIN, ''), coalesce(TYPEOUT, ''), coalesce(DTAPPOINT, ''), coalesce(SVPID, ''), coalesce(CLINIC, ''), BEGDT, ENDDT, coalesce(SVCHARGE, 0), coalesce(CLAIMCAT, ''), 4, iSessionId
                              from v_opservice_or1 where pb_cmp_cd=ipb_cmp_cd and InvNo=ifn_doc_no and fn_doc_type=ifn_doc_type;
                 --set error = 'SDT_OPServices -- 4';
       --       end if;
       --end if;
       insert into SDT_OPDx(PB_CMP_CD, FN_DOC_TYPE, OP_HN, OP_VT_DATE, OP_VT_NO, OP_ASGN_DATE, OP_ASGN_NO, INVNO, CLASSX, SL, SVID, CODESET, CODE, DESC, HIS_SessionId)
       --select PB_CMP_CD, FN_DOC_TYPE, OP_HN, OP_VT_DATE, OP_VT_NO, OP_ASGN_DATE, OP_ASGN_NO, INVNO, coalesce(CLASS, ''), ROW_NUMBER() OVER () as ls, coalesce(SVID, ''), coalesce(CODESET, ''), coalesce(CODE, ''), coalesce(DESC, ''), iSessionId
       select PB_CMP_CD, FN_DOC_TYPE, OP_HN, OP_VT_DATE, OP_VT_NO, OP_ASGN_DATE, OP_ASGN_NO, INVNO, coalesce(CLASS, ''), ROW_NUMBER() OVER () as ls, coalesce(SVID, ''), 'IT', coalesce(CODE, ''), coalesce(DESC, ''), iSessionId
                              from v_opdx where pb_cmp_cd=ipb_cmp_cd and InvNo=ifn_doc_no and fn_doc_type=ifn_doc_type;
       --set error = 'SDT_OPDx 10';
       insert into SDT_OPDx(PB_CMP_CD, FN_DOC_TYPE, OP_HN, OP_VT_DATE, OP_VT_NO, OP_ASGN_DATE, OP_ASGN_NO, INVNO, CLASSX, SL, SVID, CODESET, CODE, DESC, HIS_SessionId)
       select PB_CMP_CD, FN_DOC_TYPE, OP_HN, OP_VT_DATE, OP_VT_NO, OP_ASGN_DATE, OP_ASGN_NO, INVNO, coalesce(CLASS, ''), ROW_NUMBER() OVER () as ls, coalesce(SVID, ''), 'IN', coalesce(CODE, ''), coalesce(DESC, ''), iSessionId
                                            from v_opdx_or where pb_cmp_cd=ipb_cmp_cd and InvNo=ifn_doc_no and fn_doc_type=ifn_doc_type;
       --set error = 'SDT_OPDx 9';
    --commit;
end

select * from PBT_OPD_ICD10D;

select ROW_NUMBER() OVER () rownumber, pb_cmp_cd, op_hn, icd10_diag_cd  from PBT_OPD_ICD10D where pb_cmp_cd='10' and op_vt_date='2017-10-01';

select * from SDT_OPDX where op_hn='2017036029';

select * from SDT_BILLITEMS;-- where op_hn='2017036029';

select * from SDT_OPSERVICES where op_hn='2017036029';

select * from SDT_BILLTRAN where op_hn='2017036029';

select * from syscat.views where viewname='V_OPDX';

create view v_opdx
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
    'EC' as Class,
    a.FN_DOC_NO||'EC001' as SvId,
    b.icd10_type as SL,
    'IT' as CodeSet,
    b.icd10_diag_cd as Code,
    g.pb_icd10_des as desc
FROM FNT_RECEPT_HEAD a
LEFT JOIN
    fnm_pay c ON(c.fn_pay_cd=a.fn_pay_cd)
LEFT JOIN
    opm_pt h ON(h.op_hn=a.op_hn)
LEFT JOIN
    opm_pt_local s ON(s.op_hn=a.op_hn
    AND s.pb_cmp_cd=a.pb_cmp_cd)
left join PBT_OPD_ICD10D b on(b.pb_cmp_cd=a.pb_cmp_cd
    AND b.op_hn=a.op_hn
    AND b.op_vt_date=a.op_vt_date
    AND b.op_vt_no=a.op_vt_no
    AND b.op_asgn_date=a.op_asgn_date
    AND b.op_asgn_no=a.op_asgn_no)
left join PBM_ICD10 g on(g.pb_icd10_cd=b.icd10_diag_cd)
WHERE --a.pb_cmp_cd='1' and a.FN_DOC_NO='2017000001' and a.fn_doc_type='003' and --a.OP_HN='2005014401' and
    a.fn_pay_sts='' --and g.fn_changeitem_cd<>'31'


insert into SDT_BILLTRAN (pb_cmp_cd, hn, op_hn, fn_doc_type,
         op_vt_date, op_vt_no, op_asgn_date, op_asgn_no,
         DTTran, Invno, Amount, TFlag, pid, Name, op_name, op_sname,
         HMAIN, HCODE, PayPlan, ClaimAmt, OtherPayPlan, HIS_SessionId, HN_LOCAL, pfx)
select a.PB_CMP_CD, substr(c.op_hn_local, 3, 8), a.OP_HN, a.FN_DOC_TYPE,
                a.OP_VT_DATE, a.OP_VT_NO, a.OP_ASGN_DATE, a.OP_ASGN_NO,
                a.pb_now, a.FN_DOC_NO, sum(f.fn_paid_amt), 'A',
                b.op_id_no, PTNAME(a.OP_HN), b.op_name, b.op_sname,
                g.pb_nsho_id, g.pb_nsho_id, '80',
                sum(f.fn_paid_amt), '0', '1',
                c.op_hn_local, b.pb_pfx_des
       from FNT_RECEPT_HEAD a
       left join opm_pt b on (a.OP_HN=b.op_hn)
       left join opm_pt_local c on (a.PB_CMP_CD=c.pb_cmp_cd and a.OP_HN=c.op_hn)
       left join fnt_recept_detail f on (a.PB_CMP_CD=f.pb_cmp_cd and a.fn_doc_no=f.fn_doc_no and a.FN_DOC_TYPE=f.FN_DOC_TYPE)
       left join PBM_CMP g on (a.PB_CMP_CD=g.pb_cmp_cd)
       where a.pb_cmp_cd='1' and --a.op_hn=iop_hn and
       a.fn_doc_no='2017238652' and a.fn_doc_type='003'
       group by a.PB_CMP_CD, a.FN_DOC_DATE, a.FN_DOC_NO, a.FN_DOC_TYPE, a.OP_HN,
                a.OP_VT_DATE, a.OP_VT_NO, a.OP_ASGN_DATE, a.OP_ASGN_NO,
                a.FN_DOC_DATE, a.FN_DOC_NO, b.op_id_no, g.pb_nsho_id, c.op_hn_local, b.op_name, b.op_sname, b.pb_pfx_des, a.pb_now;
                
insert into SDT_BILLITEMS (PB_CMP_CD, FN_DOC_TYPE, OP_HN, OP_VT_DATE, OP_VT_NO, OP_ASGN_DATE, OP_ASGN_NO, INVNO,
         SVDATE, BILLMUAD, LCCODE, STDCODE, DESC, QTY, UP, CHARGEAMT, CLAIMUP, CHARGEAMOUNT, SVREFID, CLAIMCAT, HIS_SessionId, PACKSIZE, SIGCODE, SIGTEXT)
         
       select PB_CMP_CD, FN_DOC_TYPE, OP_HN, OP_VT_DATE, OP_VT_NO, OP_ASGN_DATE, OP_ASGN_NO, INVNO,
         SVDATE, BILLMUAD, coalesce(LCCODE, ''), coalesce(STDCODE, ''), coalesce(DESC, ''), QTY, UP, CHARGEAMT, CLAIMUP, CHARGEAMOUNT, coalesce(SVREFID, ''), CLAIMCAT, '1', coalesce(PACKSIZE, ''), coalesce(SIGCODE, ''), coalesce(SIGTEXT, '')
         from V_ITEMS_SSDATA2_2 where pb_cmp_cd='1' and --op_hn=iop_hn and
         INVNO='2017238652' and fn_doc_type='003';
         
insert into SDT_BillDisp(PB_CMP_CD, FN_DOC_TYPE, OP_HN, OP_VT_DATE, OP_VT_NO, OP_ASGN_DATE,
        OP_ASGN_NO, DISPID, INVNO, PID, PRESCDT, DISPDT, PRESCB, ITEMCNT, CHARGEAMT, CLAIMAMT, PAID, HIS_SessionId)
        
       select PB_CMP_CD, FN_DOC_TYPE, OP_HN, OP_VT_DATE, OP_VT_NO, OP_ASGN_DATE,
        OP_ASGN_NO, DISPID, INVNO, PID, PRESCDT, DISPDT, PRESCB, ITEMCNT, CHARGEAMT, CLAIMAMT, PAID, '1'
        from v_bill_disp2 a where a.PB_CMP_CD='1'
             and a.InvNo='2017238652'
             and a.FN_DOC_TYPE='003';
             
insert into SDT_OPServices(PB_CMP_CD, FN_DOC_TYPE, OP_HN, OP_VT_DATE, OP_VT_NO, OP_ASGN_DATE, OP_ASGN_NO, INVNO, SVID, CLASSX, HCODE, PID, CAREACCOUNT, TYPESERV, TYPEIN, TYPEOUT, DTAPPOINT, SVPID, CLINIC, BEGDT, ENDDT, SVCHARGE, CLAIMCAT, OrderId, HIS_SessionId)
       select PB_CMP_CD, FN_DOC_TYPE, OP_HN, OP_VT_DATE, OP_VT_NO, OP_ASGN_DATE, OP_ASGN_NO, INVNO, coalesce(SVID, ''), coalesce(CLASS, ''), coalesce(HCODE, ''), coalesce(PID, ''), coalesce(CAREACCOUNT, ''), '', coalesce(TYPEIN, ''), coalesce(TYPEOUT, ''), coalesce(DTAPPOINT, ''), coalesce(SVPID, ''), coalesce(CLINIC, ''), BEGDT, ENDDT, coalesce(SVCHARGE, 0), coalesce(CLAIMCAT, ''), 1, '1'
       from v_opservice_ec where pb_cmp_cd='1' and InvNo='2017238652' and fn_doc_type='003';
       
insert into  SDT_OPServices(PB_CMP_CD, FN_DOC_TYPE, OP_HN, OP_VT_DATE, OP_VT_NO, OP_ASGN_DATE, OP_ASGN_NO, INVNO, SVID, CLASSX, HCODE, PID, CAREACCOUNT, TYPESERV, TYPEIN, TYPEOUT, DTAPPOINT, SVPID, CLINIC, BEGDT, ENDDT, SVCHARGE, CLAIMCAT, OrderId, HIS_SessionId)
       select PB_CMP_CD, FN_DOC_TYPE, OP_HN, OP_VT_DATE, OP_VT_NO, OP_ASGN_DATE, OP_ASGN_NO, INVNO, coalesce(SVID, ''), coalesce(CLASS, ''), coalesce(HCODE, ''), coalesce(PID, ''), coalesce(CAREACCOUNT, ''), '', coalesce(TYPEIN, ''), coalesce(TYPEOUT, ''), coalesce(DTAPPOINT, ''), coalesce(SVPID, ''), coalesce(CLINIC, ''), BEGDT, ENDDT, coalesce(SVCHARGE, 0), coalesce(CLAIMCAT, ''), 2, '1'
                              from v_opservice_xr where pb_cmp_cd='1' and InvNo='2017238652' and fn_doc_type='003';
                              
insert into  SDT_OPServices(PB_CMP_CD, FN_DOC_TYPE, OP_HN, OP_VT_DATE, OP_VT_NO, OP_ASGN_DATE, OP_ASGN_NO, INVNO, SVID, CLASSX, HCODE, PID, CAREACCOUNT, TYPESERV, TYPEIN, TYPEOUT, DTAPPOINT, SVPID, CLINIC, BEGDT, ENDDT, SVCHARGE, CLAIMCAT, OrderId, HIS_SessionId)
                 select PB_CMP_CD, FN_DOC_TYPE, OP_HN, OP_VT_DATE, OP_VT_NO, OP_ASGN_DATE, OP_ASGN_NO, INVNO, coalesce(SVID, ''), coalesce(CLASS, ''), coalesce(HCODE, ''), coalesce(PID, ''), coalesce(CAREACCOUNT, ''), '', coalesce(TYPEIN, ''), coalesce(TYPEOUT, ''), coalesce(DTAPPOINT, ''), coalesce(SVPID, ''), coalesce(CLINIC, ''), BEGDT, ENDDT, coalesce(SVCHARGE, 0), coalesce(CLAIMCAT, ''), 3, '1'
                              from v_opservice_lb where pb_cmp_cd='1' and InvNo='2017238652' and fn_doc_type='003';
                              
insert into  SDT_OPServices(PB_CMP_CD, FN_DOC_TYPE, OP_HN, OP_VT_DATE, OP_VT_NO, OP_ASGN_DATE, OP_ASGN_NO, INVNO, SVID, CLASSX, HCODE, PID, CAREACCOUNT, TYPESERV, TYPEIN, TYPEOUT, DTAPPOINT, SVPID, CLINIC, BEGDT, ENDDT, SVCHARGE, CLAIMCAT, OrderId, HIS_SessionId)
select PB_CMP_CD, FN_DOC_TYPE, OP_HN, OP_VT_DATE, OP_VT_NO, OP_ASGN_DATE, OP_ASGN_NO, INVNO, coalesce(SVID, ''), coalesce(CLASS, ''), coalesce(HCODE, ''), coalesce(PID, ''), coalesce(CAREACCOUNT, ''), '', coalesce(TYPEIN, ''), coalesce(TYPEOUT, ''), coalesce(DTAPPOINT, ''), coalesce(SVPID, ''), coalesce(CLINIC, ''), BEGDT, ENDDT, coalesce(SVCHARGE, 0), coalesce(CLAIMCAT, ''), 4, '1'
                              from v_opservice_or where pb_cmp_cd='1' and InvNo='2017238652' and fn_doc_type='003';
                              
insert into SDT_OPDx(PB_CMP_CD, FN_DOC_TYPE, OP_HN, OP_VT_DATE, OP_VT_NO, OP_ASGN_DATE, OP_ASGN_NO, INVNO, CLASSX, SL, SVID, CODESET, CODE, DESC, HIS_SessionId)
       select PB_CMP_CD, FN_DOC_TYPE, OP_HN, OP_VT_DATE, OP_VT_NO, OP_ASGN_DATE, OP_ASGN_NO, INVNO, CLASS, SL, SVID, CODESET, CODE, DESC, '1'
                              from v_opdx where pb_cmp_cd='1' and InvNo='2017238652' and fn_doc_type='003';

insert into SDT_OPDx(PB_CMP_CD, FN_DOC_TYPE, OP_HN, OP_VT_DATE, OP_VT_NO, OP_ASGN_DATE, OP_ASGN_NO, INVNO, CLASSX, SL, SVID, CODESET, CODE, DESC, HIS_SessionId)
       select PB_CMP_CD, FN_DOC_TYPE, OP_HN, OP_VT_DATE, OP_VT_NO, OP_ASGN_DATE, OP_ASGN_NO, INVNO, coalesce(CLASS, ''), SL, coalesce(SVID, ''), coalesce(CODESET, ''), coalesce(CODE, ''), coalesce(DESC, ''), '1'
                                     from v_opdx_or where pb_cmp_cd='1' and InvNo='2017238652' and fn_doc_type='003';
                              
                              
select * from SDT_BILLTRAN where invno='2017237884';
select * from SDT_BILLITEMS where invno='2017238862';
select * from SDT_BILLDISP where invno='2017238862';
select * from SDT_BILLDISPITEMS where invno='2017238862';
select * from SDT_OPDX where invno='2017238862';
select * from SDT_OPSERVICES where invno='2017238862';


select SVCHARGE from v_opservice_xr where pb_cmp_cd='1' and InvNo='2017238863' and fn_doc_type='003'

select SVCHARGE from v_opservice_ec where pb_cmp_cd='1' and InvNo='2017238863' and fn_doc_type='003'

select SVCHARGE from v_opservice_or where pb_cmp_cd='1' and InvNo='2017238863' and fn_doc_type='003'

select PB_CMP_CD, FN_DOC_TYPE, OP_HN, OP_VT_DATE, OP_VT_NO, OP_ASGN_DATE,
        OP_ASGN_NO, DISPID, INVNO, PID, PRESCDT, DISPDT, PRESCB, ITEMCNT, CHARGEAMT, CLAIMAMT, PAID--, iSessionId
        from v_bill_disp2 a where a.PB_CMP_CD='1'
             and a.InvNo='2017238863'
             and a.FN_DOC_TYPE='003';
             
select * from syscat.views where viewname='V_ITEMS_SSDATA2_2';

select * from syscat.views where viewname='V_ITEMS_SSDATA1_2';

select * from syscat.views where viewname='V_ITEMS_SSDATA_2';

drop view V_ITEMS_SSDATA2_2;
create view V_ITEMS_SSDATA2_2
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
    (case a.PHAR when '1' then f_req_no_nhso61_1(a.PB_CMP_CD, a.OP_HN, a.OP_VT_DATE, a.OP_VT_NO, a.OP_ASGN_DATE, a.OP_ASGN_NO, a.LCCODE) else '' end) as SvRefId,
    (case a.PHAR when '1' then (select PH_UNIT_DES from PHT_ODREQ where pb_cmp_cd=a.pb_cmp_cd and ph_doc_type='PAYOPD' and ph_doc_no=a.pb_req_no and ph_drug_cd=a.pb_req_cd)
    else '' end) as Packsize,
    (case a.PHAR when '1' then (select PH_DIR_CD from PHT_ODREQ where pb_cmp_cd=a.pb_cmp_cd and ph_doc_type='PAYOPD' and ph_doc_no=a.pb_req_no and ph_drug_cd=a.pb_req_cd)
    else '' end) as sigCode,
    (case a.PHAR when '1' then (select PH_DIR_DES from PHT_ODREQ where pb_cmp_cd=a.pb_cmp_cd and ph_doc_type='PAYOPD' and ph_doc_no=a.pb_req_no and ph_drug_cd=a.pb_req_cd)
    else '' end) as sigText,
    a.CLAIMCAT
from V_ITEMS_SSDATA1_2 a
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

select * from V_ITEMS_SSDATA2_2 where pb_cmp_cd='1' and invno='2017238838';

drop view V_ITEMS_SSDATA1_2;
CREATE view V_ITEMS_SSDATA1_2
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
FROM V_ITEMS_SSDATA_2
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


--select * from FNT_OP_KEEP where pb_cmp_cd='1' and op_hn='2016097045' and op_vt_date='2017-11-01';

drop view V_ITEMS_SSDATA_2;
CREATE view V_ITEMS_SSDATA_2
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
    f_bill_item_61(f.pb_cmp_cd, f.pb_modu_cd, f.pb_req_type, f.pb_req_no, f.pb_req_cd, f.fn_cd) AS STDCode,
    f_bill_item_des61(f.pb_cmp_cd, f.pb_modu_cd, f.pb_req_type, f.pb_req_no, f.pb_req_cd, f.fn_cd) AS desc,
    --(case f.pb_req_qty when 0 then 1 else f.pb_req_qty end) as qty,
    (b.fn_pay/(f.fn_amt/(case f.pb_req_qty when 0 then 1 else f.pb_req_qty end))) qty,
    (f.fn_amt/(case f.pb_req_qty when 0 then 1 else f.pb_req_qty end)) as up,
    f.fn_amt as ChargeAmt,
    (f.fn_amt/(case f.pb_req_qty when 0 then 1 else f.pb_req_qty end)) as ClaimUp,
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
    --and a.fn_doc_no='2013028933'
    --AND c.fn_pay_cd2='U'
    --AND g.fn_changeitem_cd in ('21', '61', '71', '81', '91', 'A1', 'D1', 'E1', '51', 'H1', 'C1', 'J1') --AND f.pb_req_qty=1 --and a.PB_CMP_CD='1'
    --    --AND
    --    ( ------- -
    --        F.FN_REF_NO<>'' --OR F.FN_REF_NO IS NULL
    --        OR F.PB_REQ_TYPE<>''-- OR F.PB_REQ_TYPE IS NULL
    --        OR F.PB_REQ_NO<>''
    --    ) --AND F.OP_HN='1992005514'

select * from syscat.views where viewname='V_BILL_DISP2';
select * from syscat.views where viewname='V_BILL_DISP1';
select * from syscat.views where viewname='V_BILL_DISP2';


drop view v_bill_disp2;
create view v_bill_disp2
as
select pb_cmp_cd,
    FN_DOC_TYPE,
    op_hn,
    op_hn_local,
    OP_VT_DATE,
    OP_VT_NO,
    op_asgn_date,
    op_asgn_no, ProviderId, Dispid, InvNo, HN, PID, Prescdt, Dispdt, Prescb, sum(qty) as Itemcnt,
sum(ChargeAmount) as ChargeAmt, sum(ChargeAmount) as ClaimAmt, sum(ChargeAmount) as Paid from v_bill_disp1 a where
    --a.PB_CMP_CD='1'
    --and a.InvNo='2017000100'
    --and a.FN_DOC_TYPE='003'
    svrefid<>''
group by pb_cmp_cd,
    FN_DOC_TYPE,
    op_hn,
    op_hn_local,
    OP_VT_DATE,
    OP_VT_NO,
    op_asgn_date,
    op_asgn_no, ProviderId, Dispid, InvNo, HN, PID, Prescdt, Dispdt, Prescb


drop view v_bill_disp1;
create view v_bill_disp1
as
SELECT
    a.pb_cmp_cd,
    a.FN_DOC_TYPE,
    a.op_hn,
    s.op_hn_local,
    a.OP_VT_DATE,
    a.OP_VT_NO,
    a.op_asgn_date,
    a.op_asgn_no,                                                                                                                                                                                        h.op_id_no,
    f.pb_req_no,
    (b.fn_pay/(f.fn_amt/(case f.pb_req_qty when 0 then 1 else f.pb_req_qty end))) qty,
    b.fn_pay as ChargeAmount,
    (case f.fn_cd when '110103' then f.pb_req_no else '' end) as SvRefId,
    w.pb_nsho_id as ProviderId,
    f.pb_req_no as Dispid,
    a.FN_DOC_NO as InvNo,
    s.op_hn_local as HN,
    h.op_id_no as PID,
    f_prescdt(a.PB_CMP_CD, f.pb_req_no) as prescdt,
    f_dispdt(a.PB_CMP_CD, f.pb_req_no) as dispdt,
    z.em_dr_licno as prescb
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
LEFT JOIN
    pbm_cmp w ON(w.pb_cmp_cd=a.pb_cmp_cd)
left join
    EMM_EMPLOYEE z on (z.em_cmp_cd=a.pb_cmp_cd and z.em_cd=x.dr_cd)
WHERE --a.pb_cmp_cd='1' and s.op_hn_local='2002009658' and a.op_asgn_date='2013-10-29' and
    a.fn_pay_sts='' --and g.fn_changeitem_cd<>'31'
    and f.fn_amt<>0

select * from SDT_OPDX

select * from syscat.views where viewname='V_OPSERVICE_OR';


select * from OPT_ASSIGN

drop view v_opservice_or;

create view v_opservice_or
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
    a.FN_DOC_NO||'OR001' as SvId,
    'OP' as Class,
    z.pb_nhso_cd as HCode,
    h.op_id_no as Pid,
    '1' as CareAccount,
    '01' as TypeServ,
    '1' as TypeIn,
    '1' as TypeOut,
    '' as DTAppoint,
    GetDRId61(w.pb_cmp_cd, w.icd9_dr_cd) as SvPID,
    (case x.pb_dep_cd
      when '332' then '01'
      when '333' then '12'
      when '334' then '04'
      else '01' end) as Clinic,
    timestamp(x.op_asgn_date, x.op_asgn_time) as BegDT,
    f_discharge_opd(a.PB_CMP_CD, a.OP_HN, a.OP_VT_DATE, a.OP_VT_NO, a.OP_ASGN_DATE, a.OP_ASGN_NO) as EndDT,
    f_sum_service(a.PB_CMP_CD, a.FN_DOC_TYPE, a.FN_DOC_NO) as SvCharge,
    'OP1' as ClaimCat,
    x.dr_cmp_cd,
    x.dr_cd
FROM FNT_RECEPT_HEAD a
LEFT JOIN
    fnm_pay c ON(c.fn_pay_cd=a.fn_pay_cd)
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
left join
    pbm_cmp z on (z.pb_cmp_cd=a.pb_cmp_cd)
LEFT JOIN
    PBT_OPD_ICD9 w ON(w.pb_cmp_cd=a.pb_cmp_cd
    AND w.op_hn=a.op_hn
    AND w.op_vt_date=a.op_vt_date
    AND w.op_vt_no=a.op_vt_no
    AND w.op_asgn_date=a.op_asgn_date
    AND w.op_asgn_no=a.op_asgn_no)
WHERE --a.pb_cmp_cd='1' and a.FN_DOC_NO='2017000001' and a.fn_doc_type='003' and --a.OP_HN='2005014401' and
    a.fn_pay_sts='' --and g.fn_changeitem_cd<>'31'

select * from v_opservice_or


select * from PBT_OPD_ICD9 where pb_cmp_cd='1' and op_hn='2017036029'and op_vt_date='2017-11-01';

select * from v_opservice_or where  pb_cmp_cd='1' and op_hn='2017036029';

drop view v_opservice_or1;

create view v_opservice_or1
as
select a.PB_CMP_CD, a.FN_DOC_TYPE, a.OP_HN, a.OP_HN_LOCAL, a.OP_VT_DATE, a.OP_VT_NO, a.OP_ASGN_DATE, a.OP_ASGN_NO, a.INVNO,
 a.SVID, a.CLASS, a.HCODE, a.PID, a.CAREACCOUNT, a.TYPESERV, a.TYPEIN,
a.TYPEOUT, a.DTAPPOINT, (case a.SVPID when '' then GetDRId61(dr_cmp_cd, dr_cd) else a.SVPID end) as SVPID, a.CLINIC, a.BEGDT, a.ENDDT, a.SVCHARGE, a.CLAIMCAT
from v_opservice_or a

select * from syscat.functions where funcname='GETDRID61';

select PB_CMP_CD, FN_DOC_TYPE, OP_HN, OP_VT_DATE, OP_VT_NO, OP_ASGN_DATE, OP_ASGN_NO, INVNO, coalesce(SVID, ''), coalesce(CLASS, ''), coalesce(HCODE, ''), coalesce(PID, ''), coalesce(CAREACCOUNT, ''), '', coalesce(TYPEIN, ''), coalesce(TYPEOUT, ''), coalesce(DTAPPOINT, ''), coalesce(SVPID, '') as SVPID, coalesce(CLINIC, ''), BEGDT, ENDDT, coalesce(SVCHARGE, 0), coalesce(CLAIMCAT, ''), 4--, iSessionId
                              from v_opservice_or1 where pb_cmp_cd='1' and InvNo='2017238861' and fn_doc_type='003';
                              
select PB_CMP_CD, FN_DOC_TYPE, OP_HN, OP_VT_DATE, OP_VT_NO, OP_ASGN_DATE, OP_ASGN_NO, INVNO, coalesce(SVID, '') as SVID, coalesce(CLASS, ''), coalesce(HCODE, ''), coalesce(PID, ''), coalesce(CAREACCOUNT, ''), '', coalesce(TYPEIN, ''), coalesce(TYPEOUT, ''), coalesce(DTAPPOINT, ''), coalesce(SVPID, '') as SVPID, coalesce(CLINIC, ''), BEGDT, ENDDT, coalesce(SVCHARGE, 0), coalesce(CLAIMCAT, ''), 4--, iSessionId
                              from v_opservice_or where pb_cmp_cd='1' and InvNo='2017238861' and fn_doc_type='003';

select * from SDT_OPSERVICES

select * from SDT_BILLTRAN
                              
select * from SDT_OPDX where invno='2017238837';

select * from pbm

select * from syscat.views where viewname='V_DESPENSEDITEMS1_1';

select * from v_despenseditems1_1 where  pb_cmp_cd='1' and InvNo='2017238861' and fn_doc_type='003';

create view v_despenseditems1_1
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
FROM v_despenseditems_1 a
where a.phar<>''


insert into SDT_BillDispItems(PB_CMP_CD, FN_DOC_TYPE, OP_HN, OP_VT_DATE, OP_VT_NO, OP_ASGN_DATE, OP_ASGN_NO, INVNO,
       DISPID, PRDCAT, HOSPDRGID, DRGID, PACKSIZE,	SIGCODE, SIGTEXT, QUANTITY, UNITPRICE, CHARGEAMT)
       select PB_CMP_CD, FN_DOC_TYPE, OP_HN, OP_VT_DATE, OP_VT_NO, OP_ASGN_DATE, OP_ASGN_NO, INVNO,
       DISPID, PRDCAT, HOSPDRGID, DRGID, PACKSIZE,	SIGCODE, SIGTEXT, QUANTITY, UNITPRICE, CHARGEAMT from v_despenseditems1_1
       WHERE pb_cmp_cd='1' and InvNo='2017238861' and fn_doc_type='003';
       
insert into SDT_BillDispItems(PB_CMP_CD, FN_DOC_TYPE, OP_HN, OP_VT_DATE, OP_VT_NO, OP_ASGN_DATE, OP_ASGN_NO, INVNO,
       DISPID, PRDCAT, HOSPDRGID, DRGID, PACKSIZE,	SIGCODE, SIGTEXT, QUANTITY, UNITPRICE, CHARGEAMT, HIS_SessionId)
       select PB_CMP_CD, FN_DOC_TYPE, OP_HN, OP_VT_DATE, OP_VT_NO, OP_ASGN_DATE, OP_ASGN_NO, INVNO,
       DISPID, PRDCAT, HOSPDRGID, DRGID, PACKSIZE,	SIGCODE, SIGTEXT, QUANTITY, UNITPRICE, CHARGEAMT, '1' from v_despenseditems1_1
       WHERE pb_cmp_cd='1' and InvNo='2017238861' and fn_doc_type='003';
       
select * from SDT_OPDX



select * from SDT_OPServices

873C2F8C05DFA5C664FE90B4B84A5F64

BBE825A60F338FBDE5CC27941F3B7328

FB8C0C19DE2F8A28158E3DE97B48FEAE

select * from FNM_CODE_XML;

fn_type

select * from FNM_CODE_XML where fn_code='111404' order by fn_code;

select * from FNM_CODE_XML where fn_code='111204' order by fn_code;

select * from FNM_CODE where fn_cd='111204';-- order by fn_code;

select * from SDT_BILLDISP where pb_cmp_cd='1' and invno='2018008139';

select * from SDT_BILLDISPITEMS where pb_cmp_cd='1' and invno='2018008139';

select * from SDT_OPSERVICES where pb_cmp_cd='1' and invno='2018008139';

select * from SDT_OPDX where pb_cmp_cd='1' and invno='2018008139';

select * from syscat.views  where viewname='V_ITEMS_SSDATA2_2';

drop view V_ITEMS_SSDATA2_2;

create view V_ITEMS_SSDATA2_2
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
    (case a.PHAR when '1' then f_req_no_nhso61_1(a.PB_CMP_CD, a.OP_HN, a.OP_VT_DATE, a.OP_VT_NO, a.OP_ASGN_DATE, a.OP_ASGN_NO, a.LCCODE) else '' end) as SvRefId,
    (case a.PHAR when '1' then (select PH_UNIT_DES from PHT_ODREQ where pb_cmp_cd=a.pb_cmp_cd and ph_doc_type='PAYOPD' and ph_doc_no=a.pb_req_no and ph_drug_cd=a.pb_req_cd)
    else '' end) as Packsize,
    (case a.PHAR when '1' then (select PH_DIR_CD from PHT_ODREQ where pb_cmp_cd=a.pb_cmp_cd and ph_doc_type='PAYOPD' and ph_doc_no=a.pb_req_no and ph_drug_cd=a.pb_req_cd)
    else '' end) as sigCode,
    (case a.PHAR when '1' then (select PH_DIR_DES from PHT_ODREQ where pb_cmp_cd=a.pb_cmp_cd and ph_doc_type='PAYOPD' and ph_doc_no=a.pb_req_no and ph_drug_cd=a.pb_req_cd)
    else '' end) as sigText,
    a.CLAIMCAT
from V_ITEMS_SSDATA1_2 a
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

drop view V_ITEMS_SSDATA1_2;

CREATE view V_ITEMS_SSDATA1_2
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
FROM V_ITEMS_SSDATA_2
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

drop view V_ITEMS_SSDATA_2;

CREATE view V_ITEMS_SSDATA_2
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
    f_bill_item_61(f.pb_cmp_cd, f.pb_modu_cd, f.pb_req_type, f.pb_req_no, f.pb_req_cd, f.fn_cd) AS STDCode,
    f_bill_item_des61(f.pb_cmp_cd, f.pb_modu_cd, f.pb_req_type, f.pb_req_no, f.pb_req_cd, f.fn_cd) AS desc,
    --(case f.pb_req_qty when 0 then 1 else f.pb_req_qty end) as qty,
    (f.fn_amt/(f.fn_amt/(case f.pb_req_qty when 0 then 1 else f.pb_req_qty end))) qty,
    (f.fn_amt/(case f.pb_req_qty when 0 then 1 else f.pb_req_qty end)) as up,
    f.fn_amt as ChargeAmt,
    (f.fn_amt/(case f.pb_req_qty when 0 then 1 else f.pb_req_qty end)) as ClaimUp,
    f.fn_amt as ChargeAmount,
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
    --and a.fn_doc_no='2013028933'
    --AND c.fn_pay_cd2='U'
    --AND g.fn_changeitem_cd in ('21', '61', '71', '81', '91', 'A1', 'D1', 'E1', '51', 'H1', 'C1', 'J1') --AND f.pb_req_qty=1 --and a.PB_CMP_CD='1'
    --    --AND
    --    ( ------- -
    --        F.FN_REF_NO<>'' --OR F.FN_REF_NO IS NULL
    --        OR F.PB_REQ_TYPE<>''-- OR F.PB_REQ_TYPE IS NULL
    --        OR F.PB_REQ_NO<>''
    --    ) --AND F.OP_HN='1992005514'


select * from fnt_op_keep where pb_cmp_cd='1' and op_hn='2018001665' and op_vt_date='2018-01-10';

select * from FNT_RECEPT_DETAIL_opd where pb_cmp_cd='1' and op_hn='2018001665' and op_vt_date='2018-01-10';


select * from SDT_BILLITEMS where pb_cmp_cd='1' and invno='2018008139' and lccode='/GAU-87';

select * from PHT_ODREQ where pb_cmp_cd='1' and ph_drug_cd='/GAU-87' and ;


select PB_CMP_CD, fn_doc_no, fn_doc_type, IO_STS, bc_cd, cb_sts, sum(FN_PAID) as FN_PAID, --fn_payment_type,
BC_BOOK_CD
from BC_VIEW
where fn_doc_no='2561000010' AND fn_doc_type='002' AND PB_CMP_CD='1' AND IO_STS='O'
group by PB_CMP_CD, fn_doc_no, fn_doc_type, IO_STS, bc_cd, cb_sts, --fn_payment_type,
BC_BOOK_CD order by bc_cd, cb_sts desc

select * from syscat.views where viewname='BC_VIEW';

create view BC_VIEW(PB_CMP_CD, fn_doc_no, fn_doc_type, IO_STS, bc_cd, cb_sts, FN_CD, FN_PAID)
as
SELECT
    a.PB_CMP_CD,
    a.fn_doc_no,
    a.fn_doc_type,
    b.IO_STS,
    b.bc_cd,
    b.cb_sts,
    b.FN_CD,
    sum(a.FN_PAID_AMT) AS FN_PAID
FROM fnt_recept_detail a
INNER JOIN
    fnt_recept_head c ON(c.FN_DOC_NO=a.fn_doc_no
    AND c.FN_DOC_TYPE=a.fn_doc_type
    AND c.PB_CMP_CD=a.PB_CMP_CD)
INNER JOIN
    BCARTransform b ON(a.FN_CD=b.FN_CD
    --AND a.PB_CMP_CD=b.pb_cmp_cd
    AND a.FN_DOC_type=b.fn_doc_type
    AND b.sts='T')
--WHERE a.fn_doc_no='2016019688'
--    AND a.fn_doc_type='002'
--    AND a.PB_CMP_CD='1'
--    AND b.IO_STS='O'
GROUP BY a.PB_CMP_CD,
    a.fn_doc_no,
    a.fn_doc_type,
    b.IO_STS,
    b.bc_cd,
    b.cb_sts,
    b.FN_CD
--ORDER BY b.bc_CD,
--    b.CB_STS desc


select * from opm_pt_local where op_hn_local='2013016968';

select * from opm_pt where op_hn='2013061110';

select * from SDT_BILLDISP where pb_cmp_cd='1' and op_hn='2013061110';

select * from SDT_BILLTRAN where pb_cmp_cd='1' and invno='2018008403' and fn_doc_type='003' and pb_status='';

select * from SDT_BILLDISP where pb_cmp_cd='1' and invno='2018009025' and fn_doc_type='003' and pb_status='';
select * from SDT_BILLDISP where pb_cmp_cd='1' and invno='2018008403' and fn_doc_type='003' and pb_status='';



select PB_CMP_CD, FN_DOC_TYPE, OP_HN, OP_VT_DATE, OP_VT_NO, OP_ASGN_DATE,
        OP_ASGN_NO, DISPID, INVNO, PID, PRESCDT, DISPDT, coalesce(PRESCB, '0001'), ITEMCNT, coalesce(CHARGEAMT, 0), coalesce(CLAIMAMT, 0), coalesce(PAID, 0)--, iSessionId
        from v_bill_disp2 a where a.PB_CMP_CD='1'
             and a.InvNo='2018008889'
             and a.FN_DOC_TYPE='003';
             
select * from FNM_CODE where fn_cd='111200';

select * from FNM_CODE_XML


select * from SDT_BILLTRAN where pb_cmp_cd='1' and op_hn='2014126330';

select * from SDT_BILLITEMS where pb_cmp_cd='1' and op_hn='2014126330';

select * from SDT_BILLDISP where pb_cmp_cd='1' and op_hn='2014126330';

select * from SDT_OPDX where pb_cmp_cd='1' and op_hn='2014126330';



select PB_CMP_CD, FN_DOC_TYPE, OP_HN, OP_VT_DATE, OP_VT_NO, OP_ASGN_DATE, OP_ASGN_NO, INVNO, coalesce(CLASS, ''), ROW_NUMBER() OVER () as ls, coalesce(SVID, ''), 'IN', coalesce(CODE, ''), coalesce(DESC, ''), iSessionId
                                            from v_opdx_or where pb_cmp_cd=ipb_cmp_cd and InvNo=ifn_doc_no and fn_doc_type=ifn_doc_type;
                                            
                                            
select * from syscat.views where viewname='V_OPDX_OR';

drop view v_opdx_or;

create view v_opdx_or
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
    'OP' as Class,
    a.FN_DOC_NO||'OP001' as SvId,
    1 as SL,
    '' as CodeSet,
    b.icd9_diag_cd as Code,
    g.pb_icd9_des as desc
FROM FNT_RECEPT_HEAD a
LEFT JOIN
    fnm_pay c ON(c.fn_pay_cd=a.fn_pay_cd)
LEFT JOIN
    opm_pt h ON(h.op_hn=a.op_hn)
LEFT JOIN
    opm_pt_local s ON(s.op_hn=a.op_hn
    AND s.pb_cmp_cd=a.pb_cmp_cd)
left join PBT_OPD_ICD9 b on(b.pb_cmp_cd=a.pb_cmp_cd
    AND b.op_hn=a.op_hn
    AND b.op_vt_date=a.op_vt_date
    AND b.op_vt_no=a.op_vt_no
    AND b.op_asgn_date=a.op_asgn_date
    AND b.op_asgn_no=a.op_asgn_no)
left join PBM_ICD9 g on(g.pb_icd9_cd=b.icd9_diag_cd)
WHERE --a.pb_cmp_cd='1' and a.FN_DOC_NO='2017000001' and a.fn_doc_type='003' and --a.OP_HN='2005014401' and
    a.fn_pay_sts='' and b.icd9_diag_cd<>'' --and g.fn_changeitem_cd<>'31'

select * from PBT_OPD_ICD9;

select * from SDT_BILLTRAN where pb_cmp_cd='1' and invno='2018009025' --2013061110


select PB_CMP_CD, FN_DOC_TYPE, OP_HN, OP_VT_DATE, OP_VT_NO, OP_ASGN_DATE,
        OP_ASGN_NO, DISPID, INVNO, PID, PRESCDT, DISPDT, coalesce(PRESCB, '0001'), ITEMCNT, coalesce(CHARGEAMT, 0), coalesce(CLAIMAMT, 0), coalesce(PAID, 0)--, iSessionId
        from v_bill_disp2 a where a.PB_CMP_CD='1'
             and a.InvNo='2018009025'
             and a.FN_DOC_TYPE='003';
             
select * from syscat.views where viewname='V_BILL_DISP2';

drop view v_bill_disp2;

create view v_bill_disp2
as
select pb_cmp_cd,
    FN_DOC_TYPE,
    op_hn,
    op_hn_local,
    OP_VT_DATE,
    OP_VT_NO,
    op_asgn_date,
    op_asgn_no, ProviderId, Dispid, InvNo, HN, PID, Prescdt, Dispdt, Prescb, sum(qty) as Itemcnt,
sum(ChargeAmount) as ChargeAmt, sum(ChargeAmount) as ClaimAmt, sum(ChargeAmount) as Paid,
a.fn_expssdataxml_cd
from v_bill_disp1 a where
    --a.PB_CMP_CD='1'
    --and a.InvNo='2018009025'
    --and a.FN_DOC_TYPE='003'  and
    svrefid<>''
group by pb_cmp_cd,
    FN_DOC_TYPE,
    op_hn,
    op_hn_local,
    OP_VT_DATE,
    OP_VT_NO,
    op_asgn_date,
    op_asgn_no, ProviderId, Dispid, InvNo, HN, PID,
    Prescdt, Dispdt, Prescb, a.fn_expssdataxml_cd
    
    
select * from syscat.views where viewname='V_BILL_DISP1';

drop view v_bill_disp1;

create view v_bill_disp1
as
SELECT
    a.pb_cmp_cd,
    a.FN_DOC_TYPE,
    a.op_hn,
    s.op_hn_local,
    a.OP_VT_DATE,
    a.OP_VT_NO,
    a.op_asgn_date,
    a.op_asgn_no,                                                                                                                                                                                        h.op_id_no,
    f.pb_req_no,
    (b.fn_pay/(f.fn_amt/(case f.pb_req_qty when 0 then 1 else f.pb_req_qty end))) qty,
    b.fn_pay as ChargeAmount,
    --(case f.fn_cd when '110103' then f.pb_req_no else '' end) as SvRefId,
    f.pb_req_no as SvRefId,
    k.fn_expssdataxml_cd,
    w.pb_nsho_id as ProviderId,
    f.pb_req_no as Dispid,
    a.FN_DOC_NO as InvNo,
    s.op_hn_local as HN,
    h.op_id_no as PID,
    f_prescdt(a.PB_CMP_CD, f.pb_req_no) as prescdt,
    f_dispdt(a.PB_CMP_CD, f.pb_req_no) as dispdt,
    z.em_dr_licno as prescb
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
LEFT JOIN
    pbm_cmp w ON(w.pb_cmp_cd=a.pb_cmp_cd)
left join
    EMM_EMPLOYEE z on (z.em_cmp_cd=a.pb_cmp_cd and z.em_cd=x.dr_cd)
left join
    fnm_code k on(k.fn_cd=f.fn_cd)
WHERE --a.pb_cmp_cd='1' and s.op_hn_local='2002009658' and a.op_asgn_date='2013-10-29' and
    a.fn_pay_sts='' --and g.fn_changeitem_cd<>'31'
    and k.fn_expssdataxml_cd in ('3', '5')
    and f.fn_amt<>0
    --and a.FN_DOC_NO='2018009025'
--    and a.pb_cmp_cd='1'
--    and a.FN_DOC_TYPE='003';





select fn_expssdataxml_cd, fn_cd from fnm_code where fn_expssdataxml_cd in ('3', '5');

select * from opm_pt where op_id_no='1409900587302';

select * from opt_visit where pb_cmp_cd='1' and op_hn='2014052464' and op_vt_date='2018-01-10'

select * from OPT_ASSIGN where pb_cmp_cd='1' and op_hn='2014052464' and op_vt_date='2018-01-10'

select * from FNT_RECEPT_HEAD where  pb_cmp_cd='1' and op_hn='2014052464' and op_vt_date='2018-01-10';

select * from FNM_PAY where fn_pay_cd='3';


select * from SDT_OPDX

SELECT  *
FROM    ( SELECT    ROW_NUMBER() OVER ( ORDER BY OrderDate ) AS RowNum, *
          FROM      Orders
          WHERE     OrderDate >= '1980-01-01'
        ) AS RowConstrainedResult
WHERE   RowNum >= 1
    AND RowNum < 20
ORDER BY RowNum

create view v_opm_pt
as
SELECT ROW_NUMBER() OVER ( ORDER BY op_hn ) AS RowNum, op_hn
          FROM  opm_pt

SELECT  *
FROM  v_opm_pt
WHERE   RowNum >= 20
    AND RowNum < 25
ORDER BY RowNum

select * from sdt_opdx where pb_cmp_cd='1' and invno='2018008139';

select * from SDT_BILLTRAN where pb_cmp_cd='1' and invno='2018010013';

select * from SDT_BILLTRAN where pb_cmp_cd='1' and invno='2018010153';

select * from SDT_BILLTRAN where pb_cmp_cd='1' and invno='2018009220';
select * from SDT_BILLITEMS where pb_cmp_cd='1' and invno='2018009220';
select * from SDT_BILLDISP where pb_cmp_cd='1' and invno='2018009220';

select * from SDT_BILLTRAN where pb_cmp_cd='1' and invno='2018011047';
select * from SDT_BILLITEMS where pb_cmp_cd='1' and invno='2018011047';
select * from SDT_BILLDISP where pb_cmp_cd='1' and invno='2018011047';
select * from SDT_BILLDISPITEMS where pb_cmp_cd='1' and invno='2018011047';
select * from SDT_BILLDISP where pb_cmp_cd='1' and invno='2018011047';

select * from SDT_OPSERVICES where pb_cmp_cd='1' and svpid='0001';

select * from SDT_BILLDISP where prescb='';


prescb

select * from fnt_op_keep where pb_cmp_cd='1' and op_hn='2016024229' and op_vt_date='2018-01-11';


select * from PBM_CMP

update PBM_CMP set dr_cd='14512' where pb_cmp_cd='1';
                                        14512
select * from EMM_EMPLOYEE where em_name='สุวินัย'

select * from fnt_op_keep where pb_cmp_cd='1' and op_hn='2017053767' and op_vt_date='2018-01-12';

select dr_cd from pbm_cmp where pb_cmp_cd='1';

select * from PHM_DRUG

select * from PBM_CTRL_DETAIL

select op_vt_no from SDT_BILLTRAN where pb_cmp_cd='1' and op_vt_date='2018-01-16'order by op_vt_no desc FETCH FIRST 1 ROWS ONLY;

select * from SDT_BILLTRAN;

select * from IPT_VISIT where ip_cmp_cd='1' and ip_an='2018002361';

select * from FNT_IP_KEEP where pb_cmp_cd='1' and ip_an='2018002361';

select * from FNT_OP_KEEP where pb_cmp_cd='1' and op_hn='2013109428' and op_vt_date='2018-03-13';

select * from PHT_ODREQ where ip_cmp_cd='1' and

update FNT_IP_KEEP set fn_amt=0 where recno=12074222;

update FNT_OP_KEEP set fn_amt=0 where recno=44382038;

select * from FNT_RECEPT_HEAD  where pb_cmp_cd='1' and ip_an='2018002361';

select * from FNT_RECEPT_DETAIL where pb_cmp_cd='1' and fn_doc_no='2018064327' and fn_doc_type='003';

update FNT_RECEPT_DETAIL set fn_paid_amt=0 where idx_dno=21038526;

update FNT_RECEPT_DETAIL_IPD set fn_pay=0 where idx_no=30111042;

select * from FNT_RECEPT_DETAIL_IPD where pb_cmp_cd='1' and fn_doc_no='2018064327' and fn_doc_type='003';


select count(*) from SDT_BILLTRAN where pb_cmp_cd='1' and op_vt_date='2018-01-31';

select * from fnt_op_keep where pb_cmp_cd='1' and op_hn='2017053674' and op_vt_date='2017-07-09';

select * from fnt_op_keep where pb_cmp_cd='1' and op_hn='2017004488' and op_vt_date='2017-07-10';


select * SDT_BILLTRAN 2017004488
                                                                                    คี
select op_vt_no from SDT_BILLTRAN where pb_cmp_cd='A01' and op_vt_date='2018-04-23' order by op_vt_no desc FETCH FIRST 1 ROWS ONLY;

select * from SDT_BILLTRAN where pb_cmp_cd='A01' and op_vt_date='2018-04-23' order by op_vt_no desc FETCH FIRST 1 ROWS ONLY;


select * from xrt_head where pb_cmp_cd='1' and xr_req_date='2018-04-27'

select * from XRT_DETAIL where pb_cmp_cd='1' and xr_req_no like '2018%' and xr_pacs_id=298672


select * from opm_pt where op_sname_eng='Rattanaprapha'

select * from OPT_ASSIGN where op_hn='2018022390'

select * from table(f_s_sum_listModul5('1', f_Dateminusone(1), '003', 'U')) a

select * from syscat.functions where funcname='F_S_SUM_LISTMODUL5';

create function f_s_sum_listModul5(ipb_cmp_cd varchar(20), idoc_date date, idoc_type varchar(20), ipay_cd varchar(20))
returns table(dr_cd varchar(20), dr_sess varchar(255), dr_des varchar(255),
  drug_pay double, drug_count int, drug_avg double,
  lab_pay double, lab_count int, lab_avg double,
  or_pay double, or_count int, or_avg double,
  service_pay double, service_count int, service_avg double,
  xray_pay double, xray_count int, xray_avg double,
  total double, counts int, avg double)
LANGUAGE SQL
NO EXTERNAL ACTION
NOT DETERMINISTIC
BEGIN ATOMIC
 return (select a.dr_cd, a.dr_sess, a.dr_des,
        a.drug_pay, a.drug_count, a.drug_pay/a.drug_count as drug_avg,
        a.lab_pay, a.lab_count, a.lab_pay/a.lab_count as lab_avg,
        a.or_pay, a.or_count, a.or_pay/a.or_count as or_avg,
        a.service_pay, a.service_count, a.service_pay/a.service_count as service_avg,
        a.xray_pay, a.xray_count, a.xray_pay/a.xray_count as xray_avg,
        a.total as total, a.counts as counts, a.total/ a.counts as AVG
        from table(f_s_sum_listModul4(ipb_cmp_cd, idoc_date, idoc_type, ipay_cd)) a order by a.total/a.counts desc );
end


select * from syscat.functions where funcname='F_S_SUM_LISTMODUL4'


create function f_s_sum_listModul4(ipb_cmp_cd varchar(20), idoc_date date, idoc_type varchar(20), ipay_cd varchar(20))
returns table(dr_cd varchar(20), dr_sess varchar(255), dr_des varchar(255),drug_pay double, drug_count int, lab_pay double, lab_count int,
  xray_pay double, xray_count int, service_pay double, service_count int, or_pay double, or_count int, total double, counts int)
LANGUAGE SQL
NO EXTERNAL ACTION
NOT DETERMINISTIC
BEGIN ATOMIC
 return (select a.dr_cd, F_DRSession(ipb_cmp_cd, a.dr_cd) as dr_sess, f_drdes1(ipb_cmp_cd, a.dr_cd) as dr_des,
 sum(a.DRUG_PAY) as DRUG_PAY, sum(a.Drug_COUNT) as Drug_COUNT, sum(a.LAB_PAY) as LAB_PAY, sum(a.LAB_COUNT) as LAB_COUNT,
sum(a.XRAY_PAY) as XRAY_PAY, sum(a.XRAY_COUNT) as XRAY_COUNT, sum(a.SERVICE_PAY) as SERVICE_PAY, sum(a.SERVICE_COUNT) as SERVICE_COUNT,
sum(a.OR_PAY) as OR_PAY, sum(a.OR_COUNT) as OR_COUNT, sum(a.total) as total, sum(counts) as counts
from table(f_s_sum_listModul2(ipb_cmp_cd, idoc_date, idoc_type, ipay_cd)) a group by a.dr_cd );
end

select * from syscat.functions where funcname='F_S_SUM_LISTMODUL2';

create function f_s_sum_listModul2(ipb_cmp_cd varchar(20), idoc_date date, idoc_type varchar(20), ipay_cd varchar(20))
returns table(dr_cd varchar(20), drug_pay double, drug_count int, lab_pay double, lab_count int,
  xray_pay double, xray_count int, service_pay double, service_count int, or_pay double, or_count int, total double, COUNTs int)
LANGUAGE SQL
NO EXTERNAL ACTION
NOT DETERMINISTIC
BEGIN ATOMIC
 return (select
        (case when a.dr_cd is null
          then case when b.dr_cd is null
               then case when c.dr_cd is null
                    then case when d.dr_cd is null
                         then case when e.dr_cd is null
                              then case when f.dr_cd is null then '' else f.dr_cd end
                         else e.dr_cd end
                    else d.dr_cd end
               else c.dr_cd end
          else b.dr_cd end
     else a.dr_cd end) as DR_CD,
---a.DR_CD, b.DR_CD, c.DR_CD, d.DR_CD, e.DR_CD, F_DRDES('1', a.DR_CD),
a.NetAmount as DRUG_PAY, a.counts as Drug_COUNT, -- (a.pay/a.count) as DRUG_AVG,
b.NetAmount as LAB_PAY, b.counts as LAB_COUNT, --(b.pay/b.count) as LAB_AVG,
c.NetAmount as XRAY_PAY, c.counts as XRAY_COUNT, --(c.pay/c.count) as XRAY_AVG,
d.NetAmount as SERVICE_PAY, d.counts as SERVICE_COUNT, --(d.pay/d.count) as SERVICE_AVG,
e.NetAmount as OR_PAY, e.counts as OR_COUNT,--, (e.pay/e.count) as OR_AVG
f.NetAmount as total, f.counts as COUNTs--, (e.pay/e.count) as OR_AVG
from table(f_sum_drug(ipb_cmp_cd, idoc_date, idoc_type, ipay_cd)) a
full outer join table(f_sum_lab(ipb_cmp_cd, idoc_date, idoc_type, ipay_cd)) b on (a.dr_cd=b.dr_cd)
full outer join table(f_sum_xray(ipb_cmp_cd, idoc_date, idoc_type, ipay_cd)) c on (a.dr_cd=c.dr_cd)
full outer join table(f_sum_service(ipb_cmp_cd, idoc_date, idoc_type, ipay_cd)) d on (a.dr_cd=d.dr_cd)
full outer join table(f_sum_or(ipb_cmp_cd, idoc_date, idoc_type, ipay_cd)) e on (a.dr_cd=e.dr_cd)
full outer join table(f_sum_total(ipb_cmp_cd, idoc_date, idoc_type, ipay_cd)) f on (a.dr_cd=f.dr_cd)) ; --group by a.dr_cd, b.dr_cd, c.dr_cd, d.dr_cd, e.dr_cd);
end


select * from syscat.functions where funcname='F_S_SUM_LISTMODUL2';

create function f_s_sum_listModul2(ipb_cmp_cd varchar(20), idoc_date date, idoc_type varchar(20), ipay_cd varchar(20))
returns table(dr_cd varchar(20), drug_pay double, drug_count int, lab_pay double, lab_count int,
  xray_pay double, xray_count int, service_pay double, service_count int, or_pay double, or_count int, total double, COUNTs int)
LANGUAGE SQL
NO EXTERNAL ACTION
NOT DETERMINISTIC
BEGIN ATOMIC
 return (select
        (case when a.dr_cd is null
          then case when b.dr_cd is null
               then case when c.dr_cd is null
                    then case when d.dr_cd is null
                         then case when e.dr_cd is null
                              then case when f.dr_cd is null then '' else f.dr_cd end
                         else e.dr_cd end
                    else d.dr_cd end
               else c.dr_cd end
          else b.dr_cd end
     else a.dr_cd end) as DR_CD,
---a.DR_CD, b.DR_CD, c.DR_CD, d.DR_CD, e.DR_CD, F_DRDES('1', a.DR_CD),
a.NetAmount as DRUG_PAY, a.counts as Drug_COUNT, -- (a.pay/a.count) as DRUG_AVG,
b.NetAmount as LAB_PAY, b.counts as LAB_COUNT, --(b.pay/b.count) as LAB_AVG,
c.NetAmount as XRAY_PAY, c.counts as XRAY_COUNT, --(c.pay/c.count) as XRAY_AVG,
d.NetAmount as SERVICE_PAY, d.counts as SERVICE_COUNT, --(d.pay/d.count) as SERVICE_AVG,
e.NetAmount as OR_PAY, e.counts as OR_COUNT,--, (e.pay/e.count) as OR_AVG
f.NetAmount as total, f.counts as COUNTs--, (e.pay/e.count) as OR_AVG
from table(f_sum_drug(ipb_cmp_cd, idoc_date, idoc_type, ipay_cd)) a
full outer join table(f_sum_lab(ipb_cmp_cd, idoc_date, idoc_type, ipay_cd)) b on (a.dr_cd=b.dr_cd)
full outer join table(f_sum_xray(ipb_cmp_cd, idoc_date, idoc_type, ipay_cd)) c on (a.dr_cd=c.dr_cd)
full outer join table(f_sum_service(ipb_cmp_cd, idoc_date, idoc_type, ipay_cd)) d on (a.dr_cd=d.dr_cd)
full outer join table(f_sum_or(ipb_cmp_cd, idoc_date, idoc_type, ipay_cd)) e on (a.dr_cd=e.dr_cd)
full outer join table(f_sum_total(ipb_cmp_cd, idoc_date, idoc_type, ipay_cd)) f on (a.dr_cd=f.dr_cd)) ; --group by a.dr_cd, b.dr_cd, c.dr_cd, d.dr_cd, e.dr_cd);
end


select * from fnt_op_keep where pb_cmp_cd='1' and op_vt_date='2018-04-27' and op_hn='2017132114';


select * from table(f_s_sum_listModul5('1', f_Dateminusone(1), '003', 'U')) a


select * from syscat.functions where funcname='F_DATEMINUSONE';


select * from FNT_RECEPT_HEAD where pb_cmp_cd='3' and op_hn='2018029212'

update FNT_RECEPT_HEAD set ar_cd='580013' where pb_cmp_cd='3' and op_hn='2018029212'

select * from syscat.views where viewname='RPT_FIN_OPD_DOCNO';

CREATE view rpt_fin_opd_docno3
    (
        fn_doc_type,
        fn_doc_des,
        op_hn_local,
        pb_now,
        pb_user_now,
        fn_doc_no,
        pb_cmp_cd,
        op_hn,
        pt_name,
        fn_paid_amt,
        fn_disc_amt,
        fn_total_amt,
        fn_pay_cd,
        ar_cd,
        fn_pay_sts,
        ip_an,
        user_name
    ) AS
SELECT
    a.fn_doc_type,
    f.fn_doc_des,
    g.op_hn_local,
    a.pb_now,
    a.pb_user_now,
    a.fn_doc_no,
    a.pb_cmp_cd,
    a.op_hn,
    rtrim(ltrim(b.pb_pfx_des||' '||b.op_name||' '||b.op_sname)) AS pt_name,
    (
    SELECT
        sum(fn_paid_amt+fn_disc_amt)
    FROM fnt_recept_detail
    WHERE fn_doc_no=a.fn_doc_no
        AND fn_doc_type=a.fn_doc_type
        AND pb_cmp_cd=a.pb_cmp_cd
    ) AS fn_paid_amt,
    (
    SELECT
        sum(fn_disc_amt)
    FROM fnt_recept_detail
    WHERE fn_doc_no=a.fn_doc_no
        AND fn_doc_type=a.fn_doc_type
        AND pb_cmp_cd=a.pb_cmp_cd
    ) AS fn_disc_amt,
    (
    SELECT
        sum(fn_paid_amt)
    FROM fnt_recept_detail
    WHERE fn_doc_no=a.fn_doc_no
        AND fn_doc_type=a.fn_doc_type
        AND pb_cmp_cd=a.pb_cmp_cd
    ) AS fn_total_amt,
    a.fn_pay_cd,
    a.ar_cd,
    a.fn_pay_sts,
    a.ip_an,
    (d.pb_pfx_des||'  '||d.em_name||' '||d.em_sname) AS user_name
FROM fnt_recept_head a
LEFT JOIN
    opm_pt b ON(b.op_hn=a.op_hn)
LEFT JOIN
    scm_user_detail c ON(c.pb_user=a.pb_user_now
    AND c.pb_cmp_cd=a.pb_cmp_cd)
LEFT JOIN
    emm_employee d ON(d.em_cd=c.em_cd
    AND d.em_cmp_cd=a.pb_cmp_cd)
LEFT JOIN
    fnm_document_type f ON(f.fn_doc_type=a.fn_doc_type)
LEFT JOIN
    opm_pt_local g ON(g.pb_cmp_cd=a.pb_cmp_cd
    AND g.op_hn=a.op_hn)
    
select * from syscat.views where viewname='RPT_FIN_OPD_DOCNO1';

CREATE view rpt_fin_opd_docno4
    (
        fn_doc_type,
        fn_doc_des,
        op_hn_local,
        pb_now,
        PHARDiffDate,
        Time,
        pb_user_now,
        fn_doc_no,
        pb_cmp_cd,
        op_hn,
        pt_name,
        fn_paid_amt,
        fn_disc_amt,
        fn_total_amt,
        fn_pay_cd,
        FN_PAY_DES,
        ar_cd,
        ar_name,
        fn_pay_sts,
        ip_an,
        user_name,
        depertment,
        PHAR_DATE,
        PHAR_OPD_COUNT
    ) AS
SELECT
    a.fn_doc_type,
    f.fn_doc_des,
    g.op_hn_local,
    a.pb_now,
    --(
--    CASE
--        WHEN f_PHAR_DATE(a.PB_CMP_CD, A.OP_HN, a.op_vt_no, a.op_vt_date, a.op_asgn_no, a.op_asgn_date) is null
--        THEN null
--        ELSE f_timediff(a.pb_now, f_PHAR_DATE(a.PB_CMP_CD, A.OP_HN, a.op_vt_no, a.op_vt_date, a.op_asgn_no, a.op_asgn_date))
--    END
--    ) AS PHARDiffDate,
    F_PHAR_TIME(a.PB_CMP_CD, A.OP_HN, a.op_vt_no, a.op_vt_date, a.op_asgn_no, a.op_asgn_date, a.PB_NOW) AS PHARDiffDate,
    Time(a.pb_now) AS Time,
    a.pb_user_now,
    a.fn_doc_no,
    a.pb_cmp_cd,
    a.op_hn,
    rtrim(ltrim(b.pb_pfx_des||' '||b.op_name||' '||b.op_sname)) AS pt_name,
    (
    SELECT
        sum(fn_paid_amt+fn_disc_amt)
    FROM fnt_recept_detail
    WHERE fn_doc_no=a.fn_doc_no
        AND fn_doc_type=a.fn_doc_type
        AND pb_cmp_cd=a.pb_cmp_cd
    ) AS fn_paid_amt,
    (
    SELECT
        sum(fn_disc_amt)
    FROM fnt_recept_detail
    WHERE fn_doc_no=a.fn_doc_no
        AND fn_doc_type=a.fn_doc_type
        AND pb_cmp_cd=a.pb_cmp_cd
    ) AS fn_disc_amt,
    (
    SELECT
        sum(fn_paid_amt)
    FROM fnt_recept_detail
    WHERE fn_doc_no=a.fn_doc_no
        AND fn_doc_type=a.fn_doc_type
        AND pb_cmp_cd=a.pb_cmp_cd
    ) AS fn_total_amt,
    a.fn_pay_cd,
    h.FN_PAY_DES,
    a.ar_cd,
    l.name1 AS ar_name,
    a.fn_pay_sts,
    a.ip_an,
    (d.pb_pfx_des||'  '||d.em_name||' '||d.em_sname) AS user_name,
    z.pb_dep_des AS depertment,
    f_PHAR_DATE(a.PB_CMP_CD, A.OP_HN, a.op_vt_no, a.op_vt_date, a.op_asgn_no, a.op_asgn_date) AS PHAR_DATE,
    f_PHAR_OPD_COUNT(a.PB_CMP_CD, A.OP_HN, a.op_vt_no, a.op_vt_date, a.op_asgn_no, a.op_asgn_date) AS PHAR_OPD_COUNT
FROM fnt_recept_head a
LEFT JOIN
    opm_pt b ON(b.op_hn=a.op_hn)
LEFT JOIN
    scm_user_detail c ON(c.pb_user=a.pb_user_now
    AND c.pb_cmp_cd=a.pb_cmp_cd)
LEFT JOIN
    emm_employee d ON(d.em_cd=c.em_cd
    AND d.em_cmp_cd=a.pb_cmp_cd)
LEFT JOIN
    fnm_document_type f ON(f.fn_doc_type=a.fn_doc_type)
LEFT JOIN
    opm_pt_local g ON(g.pb_cmp_cd=a.pb_cmp_cd
    AND g.op_hn=a.op_hn)
LEFT JOIN
    fnm_pay h ON(h.FN_PAY_CD=a.FN_PAY_CD)
LEFT JOIN
    bcar l ON(l.code=a.ar_cd)
LEFT JOIN
    OPT_ASSIGN P ON(P.PB_CMP_CD=A.PB_CMP_CD
    AND P.OP_HN=A.OP_HN
    AND P.OP_VT_NO=A.OP_VT_NO
    AND P.OP_VT_DATE=A.OP_VT_DATE
    AND P.OP_ASGN_NO=A.OP_ASGN_NO
    AND P.OP_ASGN_DATE=A.OP_ASGN_DATE)
LEFT JOIN
    PBM_DEPART Z ON(Z.PB_DEP_CD=P.PB_DEP_CD
    AND Z.PB_DEP_CMP_CD=A.PB_CMP_CD)
