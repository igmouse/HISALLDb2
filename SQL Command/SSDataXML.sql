create procedure p_insert_BILLTRAN(in ipb_cmp_cd varchar(20), in ifn_doc_no varchar(20), in ifn_doc_type varchar(20), in iSessionId varchar(20))
LANGUAGE SQL
BEGIN NOT ATOMIC
--   TRAN
     declare charge double default 0;
     declare icd10_check varchar(20) default '';
     --DECLARE ID INTEGER ;
     --DECLARE SQLCODE INTEGER DEFAULT 0 ;
     --SAVEPOINT BEFORE_UPDATES ON ROLLBACK RETAIN CURSORS;

     declare exit handler for sqlexception
     begin
       rollback;
       --return -2;
       SIGNAL SQLSTATE '80001' SET MESSAGE_TEXT='Error message p_insert_billtran';
     end;

     set icd10_check = (select PB_CMP_CD from v_opdx where pb_cmp_cd=ipb_cmp_cd and InvNo=ifn_doc_no and fn_doc_type=ifn_doc_type);
     if (icd10_check is null or icd10_check='') then
        return -1;
        --SIGNAL SQLSTATE '80002' SET MESSAGE_TEXT='No ICD 10';
     end if;

     insert into SDT_BILLTRAN (pb_cmp_cd, op_hn, fn_doc_type,
         op_vt_date, op_vt_no, op_asgn_date, op_asgn_no,
         DTTran, Invno, Amount, TFlag, pid, Name,
         HMAIN, HCODE, PayPlan, ClaimAmt, OtherPayPlan, HIS_SessionId, HN_LOCAL)
         select a.PB_CMP_CD, a.OP_HN, a.FN_DOC_TYPE,
                a.OP_VT_DATE, a.OP_VT_NO, a.OP_ASGN_DATE, a.OP_ASGN_NO,
                a.FN_DOC_DATE, a.FN_DOC_NO, sum(f.fn_paid_amt), 'A',
                b.op_id_no, PTNAME(a.OP_HN),
                g.pb_nsho_id, g.pb_nsho_id, '80',
                sum(f.fn_paid_amt), '0', iSessionId, c.op_hn_local
       from FNT_RECEPT_HEAD a
       left join opm_pt b on (a.OP_HN=b.op_hn)
       left join opm_pt_local c on (a.PB_CMP_CD=c.pb_cmp_cd and a.OP_HN=c.op_hn)
       left join fnt_recept_detail f on (a.PB_CMP_CD=f.pb_cmp_cd and a.fn_doc_no=f.fn_doc_no and a.FN_DOC_TYPE=f.FN_DOC_TYPE)
       left join PBM_CMP g on (a.PB_CMP_CD=g.pb_cmp_cd)
       where a.pb_cmp_cd=ipb_cmp_cd and --a.op_hn=iop_hn and
       a.fn_doc_no=ifn_doc_no and a.fn_doc_type=ifn_doc_type
       group by a.PB_CMP_CD, a.FN_DOC_DATE, a.FN_DOC_NO, a.FN_DOC_TYPE, a.OP_HN,
                a.OP_VT_DATE, a.OP_VT_NO, a.OP_ASGN_DATE, a.OP_ASGN_NO,
                a.FN_DOC_DATE, a.FN_DOC_NO, b.op_id_no, g.pb_nsho_id, c.op_hn_local;

--   TRAN ITEMS
       insert into SDT_BILLITEMS (PB_CMP_CD, FN_DOC_TYPE, OP_HN, OP_VT_DATE, OP_VT_NO, OP_ASGN_DATE, OP_ASGN_NO, INVNO,
         SVDATE, BILLMUAD, LCCODE, STDCODE, DESC, QTY, UP, CHARGEAMT, CLAIMUP, CHARGEAMOUNT, SVREFID, CLAIMCAT, HIS_SessionId)
       select PB_CMP_CD, FN_DOC_TYPE, OP_HN, OP_VT_DATE, OP_VT_NO, OP_ASGN_DATE, OP_ASGN_NO, INVNO,
         SVDATE, BILLMUAD, coalesce(LCCODE, ''), coalesce(STDCODE, ''), coalesce(DESC, ''), QTY, UP, CHARGEAMT, CLAIMUP, CHARGEAMOUNT, coalesce(SVREFID, ''), CLAIMCAT, iSessionId
         from V_ITEMS_SSDATA2 where pb_cmp_cd=ipb_cmp_cd and --op_hn=iop_hn and
         INVNO=ifn_doc_no and fn_doc_type=ifn_doc_type;

       -- Dispensing
       insert into SDT_BillDisp(PB_CMP_CD, FN_DOC_TYPE, OP_HN, OP_VT_DATE, OP_VT_NO, OP_ASGN_DATE,
        OP_ASGN_NO, DISPID, INVNO, PID, PRESCDT, DISPDT, PRESCB, ITEMCNT, CHARGEAMT, CLAIMAMT, PAID, HIS_SessionId)
       select PB_CMP_CD, FN_DOC_TYPE, OP_HN, OP_VT_DATE, OP_VT_NO, OP_ASGN_DATE,
        OP_ASGN_NO, DISPID, INVNO, PID, PRESCDT, DISPDT, PRESCB, ITEMCNT, CHARGEAMT, CLAIMAMT, PAID, iSessionId
        from v_bill_disp2 a where a.PB_CMP_CD=ipb_cmp_cd
             and a.InvNo=ifn_doc_no
             and a.FN_DOC_TYPE=ifn_doc_type;
       -- Dispensing ITEMS
       insert into SDT_BillDispItems(PB_CMP_CD, FN_DOC_TYPE, OP_HN, OP_VT_DATE, OP_VT_NO, OP_ASGN_DATE, OP_ASGN_NO, INVNO,
       DISPID, PRDCAT, HOSPDRGID, DRGID, PACKSIZE,	SIGCODE, SIGTEXT, QUANTITY, UNITPRICE, CHARGEAMT, HIS_SessionId)
       select PB_CMP_CD, FN_DOC_TYPE, OP_HN, OP_VT_DATE, OP_VT_NO, OP_ASGN_DATE, OP_ASGN_NO, INVNO,
       DISPID, PRDCAT, HOSPDRGID, DRGID, PACKSIZE,	SIGCODE, SIGTEXT, QUANTITY, UNITPRICE, CHARGEAMT, iSessionId from v_despenseditems1
       WHERE PB_CMP_CD=ipb_cmp_cd
           AND FN_DOC_TYPE=ifn_doc_type
           AND INVNO=ifn_doc_no;
       --  OPServices
       insert into SDT_OPServices(PB_CMP_CD, FN_DOC_TYPE, OP_HN, OP_VT_DATE, OP_VT_NO, OP_ASGN_DATE, OP_ASGN_NO, INVNO, SVID, CLASS, HCODE, PID, CAREACCOUNT, TYPESERV, TYPEIN, TYPEOUT, DTAPPOINT, SVPID, CLINIC, BEGDT, ENDDT, SVCHARGE, CLAIMCAT, OrderId, HIS_SessionId)
       select PB_CMP_CD, FN_DOC_TYPE, OP_HN, OP_VT_DATE, OP_VT_NO, OP_ASGN_DATE, OP_ASGN_NO, INVNO, SVID, CLASS, HCODE, PID, CAREACCOUNT, TYPESERV, TYPEIN, TYPEOUT, DTAPPOINT, SVPID, CLINIC, BEGDT, ENDDT, SVCHARGE, CLAIMCAT, 1, iSessionId
       from v_opservice_ec where pb_cmp_cd=ipb_cmp_cd and InvNo=ifn_doc_no and fn_doc_type=ifn_doc_type;
       set charge = (select SVCHARGE from v_opservice_xr where pb_cmp_cd=ipb_cmp_cd and InvNo=ifn_doc_no and fn_doc_type=ifn_doc_type);
       if (not charge is null) then
              if (charge>0) then
                 insert into  SDT_OPServices(PB_CMP_CD, FN_DOC_TYPE, OP_HN, OP_VT_DATE, OP_VT_NO, OP_ASGN_DATE, OP_ASGN_NO, INVNO, SVID, CLASS, HCODE, PID, CAREACCOUNT, TYPESERV, TYPEIN, TYPEOUT, DTAPPOINT, SVPID, CLINIC, BEGDT, ENDDT, SVCHARGE, CLAIMCAT, OrderId, HIS_SessionId)
                 select PB_CMP_CD, FN_DOC_TYPE, OP_HN, OP_VT_DATE, OP_VT_NO, OP_ASGN_DATE, OP_ASGN_NO, INVNO, SVID, CLASS, HCODE, PID, CAREACCOUNT, TYPESERV, TYPEIN, TYPEOUT, DTAPPOINT, SVPID, CLINIC, BEGDT, ENDDT, SVCHARGE, CLAIMCAT, 2, iSessionId
                              from v_opservice_xr where pb_cmp_cd=ipb_cmp_cd and InvNo=ifn_doc_no and fn_doc_type=ifn_doc_type;
              end if;
       end if;
       set charge = (select SVCHARGE from v_opservice_lb where pb_cmp_cd=ipb_cmp_cd and InvNo=ifn_doc_no and fn_doc_type=ifn_doc_type);
       if (not charge is null) then
              if (charge>0) then
                 insert into  SDT_OPServices(PB_CMP_CD, FN_DOC_TYPE, OP_HN, OP_VT_DATE, OP_VT_NO, OP_ASGN_DATE, OP_ASGN_NO, INVNO, SVID, CLASS, HCODE, PID, CAREACCOUNT, TYPESERV, TYPEIN, TYPEOUT, DTAPPOINT, SVPID, CLINIC, BEGDT, ENDDT, SVCHARGE, CLAIMCAT, OrderId, HIS_SessionId)
                 select PB_CMP_CD, FN_DOC_TYPE, OP_HN, OP_VT_DATE, OP_VT_NO, OP_ASGN_DATE, OP_ASGN_NO, INVNO, SVID, CLASS, HCODE, PID, CAREACCOUNT, TYPESERV, TYPEIN, TYPEOUT, DTAPPOINT, SVPID, CLINIC, BEGDT, ENDDT, SVCHARGE, CLAIMCAT, 3, iSessionId
                              from v_opservice_lb where pb_cmp_cd=ipb_cmp_cd and InvNo=ifn_doc_no and fn_doc_type=ifn_doc_type;
              end if;
       end if;
       insert into SDT_OPDx(PB_CMP_CD, FN_DOC_TYPE, OP_HN, OP_VT_DATE, OP_VT_NO, OP_ASGN_DATE, OP_ASGN_NO, INVNO, CLASS, SL, SVID, CODESET, CODE, DESC, HIS_SessionId)
       select PB_CMP_CD, FN_DOC_TYPE, OP_HN, OP_VT_DATE, OP_VT_NO, OP_ASGN_DATE, OP_ASGN_NO, INVNO, CLASS, SL, SVID, CODESET, CODE, DESC, iSessionId
                              from v_opdx where pb_cmp_cd=ipb_cmp_cd and InvNo=ifn_doc_no and fn_doc_type=ifn_doc_type;
    commit;
end


create table PBT_SSDataGenerator
(
       ID bigint GENERATED ALWAYS AS IDENTITY(START WITH 1, INCREMENT BY 1, NO CACHE) primary key,
       pb_cmp_cd varchar(20) default '' not null,
       sessionId bigint default 0 not null,
       op_hn varchar(20) default '' not null,
       op_hn_local varchar(20) default '' not null,
       op_id varchar(20) default '' not null,
       PB_USER_CREATE VARCHAR (20) not null default '',
       PB_USER_LAST VARCHAR (20) not null default '',
       PB_USER_NOW VARCHAR (20) not null default '',
       pb_now timestamp default current timestamp
)

select * from PBM_CTRL;

select * from PBM_CTRL_DETAIL

create table SDH_HEADER
(
       ID bigint GENERATED ALWAYS AS IDENTITY(START WITH 1, INCREMENT BY 1, NO CACHE) primary key,
       HospCode           varchar(20) default '' not null, --5
       HospName           varchar(255) default '' not null, --255
       GenDT              varchar(20) default '' not null, --19
       SessionId          varchar(20) default '' not null, --4+
       PB_USER_CREATE VARCHAR (20) not null default '',
       PB_USER_LAST VARCHAR (20) not null default '',
       PB_USER_NOW VARCHAR (20) not null default '',
       pb_now timestamp default current timestamp
)

--drop table SDT_BILLTRAN;



create table SDT_BILLTRAN
(
       ID bigint GENERATED ALWAYS AS IDENTITY(START WITH 1, INCREMENT BY 1, NO CACHE) primary key,
       PB_CMP_CD           varchar(20) default '' not null, --4+
       NHSO_SessionId           varchar(20) default '' not null, --4+
       op_vt_date          date default null,
       op_asgn_date        date default null,
       op_vt_no            int default 0 not null,
       op_asgn_no          int default 0 not null,
       fn_doc_type         varchar(20) default '' not null,
       HN_LOCAL            varchar(20) default '' not null,
       SessionId           varchar(20) default '' not null, --4+
       Authcode            varchar(20) default '' not null, --7
       DTTran              date    default null not null, --19
       HCode               varchar(20) default '' not null, --5
       Invno               varchar(20) default '' not null, --9+
       Billno              varchar(20) default '' not null, --9+
       HN                  varchar(20) default '' not null, --5+
       MemberNo            varchar(255) default '' not null,--5+
       Amount              DOUBLE default 0       not null, --4+
       Paid                DOUBLE default 0       not null, --4+
       VerCode             varchar(255)default '' not null, --5+
       TFlag               varchar(20) default '' not null, --1
       Pid                 varchar(20) default '' not null, --13
       Name                varchar(255) default '' not null,--10+
       HMain               varchar(20) default '' not null, --5
       PayPlan             varchar(20) default '' not null, --2
       ClaimAmt            DOUBLE default 0 not null,       --4+
       OtherPayPlan        varchar(20) default '' not null, --2
       OtherPay            varchar(20) default '' not null, --4+
       pb_status           varchar(20) default '' not null,
       PB_USER_CREATE VARCHAR (20) not null default '',
       PB_USER_LAST VARCHAR (20) not null default '',
       PB_USER_NOW VARCHAR (20) not null default '',
       pb_now timestamp default current timestamp
)


--drop table SDT_BillItems;

create table SDT_BillItems
(
        ID bigint GENERATED ALWAYS AS IDENTITY(START WITH 1, INCREMENT BY 1, NO CACHE) primary key,
        PB_CMP_CD           varchar(20) default '' not null, --4+
        FN_DOC_TYPE        varchar(20) default '' not null, --4+
        OP_HN              varchar(20) default '' not null, --4+
        OP_VT_DATE         date default null,
        OP_VT_NO           int default 0 not null,
        OP_ASGN_DATE       date default null,
        OP_ASGN_NO         int default 0 not null,
        INVNO              varchar(20) default '' not null, --4+
        SVDATE             date default null,
        BILLMUAD           varchar(20) default '' not null, --4+
        LCCODE             varchar(20) default '' not null, --4+
        STDCODE            varchar(20) default '' not null, --4+
        DESC               varchar(255) default '' not null, --4+
        QTY                double default 0 not null, --9+
        UP                 double default 0 not null, --9+
        CHARGEAMT          double default 0 not null, --9+
        CLAIMUP            double default 0 not null, --9+
        CHARGEAMOUNT       double default 0 not null, --9+
        SVREFID            varchar(20) default '' not null, --4+
        CLAIMCAT           varchar(20) default '' not null, --4+
       --pb_cmp_cd           varchar(20) default '' not null, --4+
--       op_vt_date          date default null,
--       --fn_doc_no           varchar(20) default '' not null, --4+
--       fn_doc_type         varchar(20) default '' not null, --4+
--       op_hn               varchar(20) default '' not null, --4+
--       op_hn_local         varchar(20) default '' not null, --4+
--       SessionId           varchar(20) default '' not null, --4+
--       fn_cd               varchar(20) default '' not null, --4+
--       pb_modu_cd          varchar(20) default '' not null, --4+
--       pb_req_type         varchar(20) default '' not null, --4+
--       Invno               varchar(20) default '' not null, --9+
--       SvDate              date default null,
--       BillMuad            varchar(20) default '' not null, --1
--       LCCode              varchar(20) default '' not null, --9+
--       STDCode             varchar(20) default '' not null, --5+
--       DESC                varchar(255) default '' not null, --10+
--       QTY                 double default 0 not null, --9+
--       UP                  double default 0 not null, --9+
--       ChargeAmt           double default 0 not null, --9+
--       ClaimUP             double default 0 not null, --9+
--       ClaimAmount         double default 0 not null, --9+
--       SevRefID            varchar(20) default '' not null, --9+
--       ClaimCat            varchar(20) default '' not null, --3
       PB_STATUS             varchar(20) not null default '',
       PB_USER_CREATE        VARCHAR (20) not null default '',
       PB_USER_LAST          VARCHAR (20) not null default '',
       PB_USER_NOW           VARCHAR (20) not null default '',
       pb_now                timestamp default current timestamp
)

--drop table SDT_BillDisp;

create table SDT_BillDisp
(
       ID bigint GENERATED ALWAYS AS IDENTITY(START WITH 1, INCREMENT BY 1, NO CACHE) primary key,
       PB_CMP_CD           varchar(20) default '' not null, --4+
       FN_DOC_TYPE        varchar(20) default '' not null, --4+
       NHSO_SessionId      varchar(20) default '' not null, --4+
       op_vt_date          date default null,
       op_asgn_date        date default null,
       op_vt_no            int default 0 not null,
       op_asgn_no          int default 0 not null,
       HN                  varchar(20) default '' not null, --5+
       Dispid              varchar(20) default '' not null, --5+
       Invno               varchar(20) default '' not null, --5+
       PID                 varchar(20) default '' not null, --5+
       Prescdt             timestamp,
       Dispdt              timestamp,
       Itemcnt             int default 0 not null,
       ChargeAmt           double default 0 not null,
       ClaimAmt            double default 0 not null,
       OtherPay            double default 0 not null,
       Reimburser          varchar(20) default '' not null, --5+
       BenefitPlan         varchar(20) default '' not null, --5+
       DispeStat           varchar(20) default '' not null, --5+
       SvId                varchar(20) default '' not null, --5+
       DayCover            varchar(20) default '' not null, --5+
       PB_STATUS             varchar(20) not null default '',
       PB_USER_CREATE        VARCHAR (20) not null default '',
       PB_USER_LAST          VARCHAR (20) not null default '',
       PB_USER_NOW           VARCHAR (20) not null default '',
       pb_now                timestamp default current timestamp
)

drop table SDT_BillDispItems;

create table SDT_BillDispItems
(
       ID bigint GENERATED ALWAYS AS IDENTITY(START WITH 1, INCREMENT BY 1, NO CACHE) primary key,
       PB_CMP_CD           varchar(20) default '' not null, --4+
       FN_DOC_TYPE         varchar(20) default '' not null, --4+
       OP_HN               varchar(20) default '' not null, --4+
       OP_HN_LOCAL         varchar(20) default '' not null, --4+
       op_vt_date          date default null,
       op_asgn_date        date default null,
       op_vt_no            int default 0 not null,
       op_asgn_no          int default 0 not null,
       Invno               varchar(20) default '' not null, --5+
       DISPID              varchar(20) default '' not null, --5+
       PRDCAT              varchar(20) default '' not null, --5+
       HOSPDRGID           varchar(20) default '' not null, --5+
       DRGID               varchar(20) default '' not null, --5+
       dfsCODE             varchar(255) default '' not null, --5+
       dfsTEXT             varchar(255) default '' not null, --5+
       PACKSIZE            varchar(255) default '' not null, --5+
       SIGCODE             varchar(255) default '' not null, --5+
       SIGTEXT             varchar(255) default '' not null, --5+
       QUANTITY            int default 0 not null,
       UNITPRICE           double default 0 not null, --5+
       CHARGEAMT           double default 0 not null, --5+
       REIMBPRICE          double default 0 not null, --5+
       REIMBAMT            double default 0 not null, --5+
       PrdSeCode           varchar(20) default '' not null, --5+
       ClaimCont           varchar(20) default '' not null, --5+
       ClaimCat            varchar(20) default '' not null, --5+
       MultiDisp           varchar(255) default '' not null, --5+
       SupplyFor           varchar(20) default '' not null, --5+
       PB_STATUS             varchar(20) not null default '',
       PB_USER_CREATE        VARCHAR (20) not null default '',
       PB_USER_LAST          VARCHAR (20) not null default '',
       PB_USER_NOW           VARCHAR (20) not null default '',
       pb_now                timestamp default current timestamp
)

PB_CMP_CD	FN_DOC_TYPE	OP_HN	OP_HN_LOCAL	OP_VT_DATE	OP_VT_NO	OP_ASGN_DATE	OP_ASGN_NO	INVNO	SVDATE	BILLMUAD	PHAR
DISPID	PRDCAT	HOSPDRGID	DRGID	PACKSIZE	SIGCODE	SIGTEXT	QUANTITY	UNITPRICE	CHARGEAMT


select * from SDT_BillItems;

create table fnm_ssdxml
(
       ID bigint GENERATED ALWAYS AS IDENTITY(START WITH 1, INCREMENT BY 1, NO CACHE) primary key,
       fn_ssd_cd varchar(20) default '' not null,
       fn_ssd_des varchar(255) default '' not null,
       PB_USER_CREATE VARCHAR (20) not null default '',
       PB_USER_LAST VARCHAR (20) not null default '',
       PB_USER_NOW VARCHAR (20) not null default '',
       pb_now timestamp default current timestamp
)

alter table fnm_code add  fn_expssdataxml_cd varchar(20) default '' not null;

--create procedure p_insert_BILLTRAN(in ipb_cmp_cd varchar(20), in iop_hn varchar(20), in iop_vt_date date)

select * from FNM_DOCUMENT_TYPE
select * from PHM_DRUG where ph_tradname like '%KY JE%';

drop function v_ssd_item_61A;

create function f_ssd_item_61A(ipb_cm_cd varchar(20), imodule varchar(20), ireq_no varchar(20), ireq varchar(20))
returns varchar(20)
LANGUAGE SQL
BEGIN ATOMIC
  declare req varchar(20) default '';
--  if (imodule='PHAR') then
--    set req = ireq;
  if (imodule='XRAY') then
    set req = (select b.pb_reimburse_cd
           from XRT_DETAIL a
           left join XRM_CODE b on (a.XR_CD=b.XR_cd and a.XR_GRP=b.xr_grp)
           where a.XR_REQ_NO=ireq_no and a.xr_cd=ireq and a.pb_cmp_cd=ipb_cm_cd fetch first 1 rows only);
  elseif (imodule='LAB') then
    set req = (select b.pb_reimburse_cd
           from LBT_DETAIL a
           left join LBM_CODE b on (a.LB_CD=b.LB_cd and a.LB_GRP=b.lb_grp)
           where a.LB_REQ_NO=ireq_no and a.lb_cd=ireq and a.pb_cmp_cd=ipb_cm_cd fetch first 1 rows only);
  elseif (imodule='PHAR') then
    set req = (select a.ph_ptucode
           from PHM_DRUG a
           where a.ph_drug_cd=ireq);
  elseif (imodule='DENTAL') then
    set req = (select b.pb_reimburse_cd
           from DTT_DETAIL a
           left join DTM_CODE b on (a.DT_CD=b.DT_cd and a.DT_GRP=b.DT_grp)
           where a.DT_REQ_NO=ireq_no and a.DT_cd=ireq and a.pb_cmp_cd=ipb_cm_cd fetch first 1 rows only);
  elseif (imodule='OTHER') then
    set req = (select b.pb_reimburse_cd
           from SVT_DETAIL a
           left join SVM_CODE b on (a.SV_CD=b.sv_cd and a.sv_GRP_cd=b.sv_grp_cd)
           where a.SV_REQ_NO=ireq_no and a.sv_cd=ireq and a.pb_cmp_cd=ipb_cm_cd fetch first 1 rows only);
  elseif (imodule='Hemo') then
    set req = (select b.pb_reimburse_cd
           from KYT_DETAIL a
           left join KYM_CODE b on (a.KY_CD=b.KY_cd and a.KY_GRP=b.KY_grp)
           where a.KY_REQ_NO=ireq_no and a.KY_cd=ireq and a.pb_cmp_cd=ipb_cm_cd fetch first 1 rows only);
  end if;
  if (req='') then
    set req = ireq;
  end if;
  return req;
end

select * from PHM_DRUG where ph_tradname like '%KY%';

select * from PHT_ODREQ

--drop function f_ssd_item_des61A;

create function f_ssd_item_dir_61A(ipb_cmp_cd varchar(20), iph_doc_no varchar(20), iph_drug_cd varchar(20))
returns varchar(255)
LANGUAGE SQL
BEGIN ATOMIC
  declare dirc varchar(255) default '';
  set dirc = (select ph_dir_des from pht_odreq where
    pb_cmp_cd=ipb_cmp_cd and ph_doc_no=iph_doc_no and ph_drug_cd=iph_drug_cd fetch first 1 rows only);
  return dirc;
end


create function f_ssd_item_des61A(ipb_cm_cd varchar(20), imodule varchar(20), ireq_no varchar(20), ireq varchar(20))
returns varchar(255)
LANGUAGE SQL
BEGIN ATOMIC
  declare req varchar(255) default '';
--  if (imodule='PHAR') then
--    set req = ireq;
  if (imodule='XRAY') then
    set req = (select b.xr_des
           from XRT_DETAIL a
           left join XRM_CODE b on (a.XR_CD=b.XR_cd and a.XR_GRP=b.xr_grp)
           where a.XR_REQ_NO=ireq_no and a.xr_cd=ireq and a.pb_cmp_cd=ipb_cm_cd fetch first 1 rows only);
  elseif (imodule='LAB') then
    set req = (select b.lb_des
           from LBT_DETAIL a
           left join LBM_CODE b on (a.LB_CD=b.LB_cd and a.LB_GRP=b.lb_grp)
           where a.LB_REQ_NO=ireq_no and a.lb_cd=ireq and a.pb_cmp_cd=ipb_cm_cd fetch first 1 rows only);
  elseif (imodule='PHAR') then
    set req = (select a.ph_tradname
           from PHM_DRUG a
           where a.ph_drug_cd=ireq fetch first 1 rows only);
  elseif (imodule='DENTAL') then
    set req = (select b.dt_des
           from DTT_DETAIL a
           left join DTM_CODE b on (a.DT_CD=b.DT_cd and a.DT_GRP=b.DT_grp)
           where a.DT_REQ_NO=ireq_no and a.DT_cd=ireq and a.pb_cmp_cd=ipb_cm_cd fetch first 1 rows only);
  elseif (imodule='OTHER') then
    set req = (select b.sv_des
           from SVT_DETAIL a
           left join SVM_CODE b on (a.SV_CD=b.sv_cd and a.sv_GRP_cd=b.sv_grp_cd)
           where a.SV_REQ_NO=ireq_no and a.sv_cd=ireq and a.pb_cmp_cd=ipb_cm_cd fetch first 1 rows only);
  elseif (imodule='Hemo') then
    set req = (select b.ky_des
           from KYT_DETAIL a
           left join KYM_CODE b on (a.KY_CD=b.KY_cd and a.KY_GRP=b.KY_grp)
           where a.KY_REQ_NO=ireq_no and a.KY_cd=ireq and a.pb_cmp_cd=ipb_cm_cd fetch first 1 rows only);
  end if;
--  IF (REQ='') THEN
--    SET REQ = IREQ;
--  END IF;
  return req;
end



drop table pbm_cmp_nsho;
create table pbm_cmp_nsho
(
       ID bigint GENERATED ALWAYS AS IDENTITY(START WITH 1, INCREMENT BY 1, NO CACHE) primary key,
       pb_def_nsho_cmp_des varchar(255) not null default '',
       pb_def_nsho_cd varchar(20) not null default '',
       pb_def_nsho_dr_cd varchar(20) not null default '',
       PB_USER_CREATE VARCHAR (20) not null default '',
       PB_USER_LAST VARCHAR (20) not null default '',
       PB_USER_NOW VARCHAR (20) not null default '',
       pb_now timestamp default current timestamp
)

insert into pbm_cmp_nsho(pb_def_nsho_cmp_des, pb_def_nsho_dr_cd)

select * from syscat.views where viewname='SEARCH_SSDATA';

CREATE view search_ssdata
    (
        pb_cmp_cd,
        fn_doc_no,
        fn_doc_type,
        op_hn_ssdata, --op_asgn_time,
        op_hn_local,
        op_id_no,
        op_hn,
        op_vt_date,
        op_vt_no,
        op_asgn_date,
        OP_asgn_no,
        ptname,
        doctor,
        fn_pay_des,
        PB_SSO_ID,
        Amount,
        icd10_dr_cd
    ) AS
SELECT
    a.pb_cmp_cd,
    a.fn_doc_no,
    a.fn_doc_type, --substr(rtrim(ltrim(char(int(substr(c.op_hn_local, 1, 4))+543))), 3, 2)||substr(c.op_hn_local, 6, 5) as op_hn_ssdata,
    --substr(rtrim(ltrim(char(int(substr(c.op_hn_local, 3, 2))))), 3, 2)||substr(c.op_hn_local, 6, 5) as op_hn_ssdata,
    substr(c.op_hn_local, 3, 2)||'-'||substr(c.op_hn_local, 5, 6) AS op_hn_ssdata, --e.op_asgn_time,
    c.op_hn_local,
    b.op_id_no,
    a.op_hn,
    a.op_vt_date,
    a.op_vt_no,
    timestamp(a.op_asgn_date, e.op_asgn_time) AS op_asgn_date,
    a.OP_asgn_no,
    (b.pb_pfx_des||' '||b.op_name||' '||b.op_sname) AS ptname,
    GETUSER(a.pb_cmp_cd, e.dr_cd) AS doctor,
    d.fn_pay_des, --, sum(f.fn_paid_amt) as fn_paid_amt
    f.pb_nsho_id as PB_SSO_ID,
    sum(g.fn_paid_amt) AS Amount,
    h.icd10_dr_cd
FROM FNT_RECEPT_HEAD a
LEFT JOIN
    opm_pt b ON(a.OP_HN=b.op_hn)
LEFT JOIN
    opm_pt_local c ON(c.pb_cmp_cd=a.pb_cmp_cd
    AND c.op_hn=b.op_hn)
LEFT JOIN
    fnm_pay d ON(d.fn_pay_cd=a.FN_PAY_CD)-- and d.fn_pay_cd2='U')
LEFT JOIN
    opt_assign e ON(e.pb_cmp_cd=a.pb_cmp_cd
    AND e.op_hn=a.op_hn
    AND e.op_vt_date=a.op_vt_date
    AND e.op_vt_no=a.op_vt_no
    AND a.OP_ASGN_DATE=e.op_asgn_date
    AND a.OP_ASGN_NO=e.op_asgn_no) --left join fnt_recept_detail f on (f.pb_cmp_cd=a.pb_cmp_cd and f.fn_doc_type=a.fn_doc_type and f.fn_doc_no=f.fn_doc_no)
LEFT JOIN
    PBM_CMP f ON(f.pb_cmp_cd=a.pb_cmp_cd)
LEFT JOIN
    FNT_RECEPT_DETAIL g ON (g.pb_cmp_cd=a.pb_cmp_cd
    AND g.fn_doc_no=a.fn_doc_no
    AND g.fn_doc_type=a.fn_doc_type)
LEFT JOIN
    pbt_opd_icd10h h ON(h.pb_cmp_cd=a.pb_cmp_cd
    AND h.op_hn=a.op_hn
    AND h.op_vt_date=a.op_vt_date
    AND h.op_vt_no=a.op_vt_no
    AND h.OP_ASGN_DATE=a.op_asgn_date
    AND h.OP_ASGN_NO=a.op_asgn_no)
WHERE --a.PB_CMP_CD='1' and a.OP_VT_DATE='2012-03-30' and
    a.fn_doc_type='003'
    AND a.FN_PAY_STS<>'CANCEL'
    AND d.fn_pay_cd2='S'
    AND
    (
        not h.icd10_dr_cd is null
    ) --and not h.icd10_dr_cd is null --group by a.pb_cmp_cd, a.fn_doc_no, a.fn_doc_type, c.op_hn_local, a.op_hn, a.op_vt_date, a.op_vt_no, a.op_asgn_date, a.OP_asgn_no,
    --b.pb_pfx_des, b.op_name, b.op_sname, e.dr_cd
    --order by a.op_vt_date, a.op_vt_no, a.op_asgn_date, a.OP_asgn_no
GROUP BY a.pb_cmp_cd,
    a.fn_doc_no,
    a.fn_doc_type,
    c.op_hn_local,
    c.op_hn_local,
    c.op_hn_local,
    b.op_id_no,
    a.op_hn,
    a.op_vt_date,
    a.op_vt_no,
    a.op_asgn_date,
    a.OP_asgn_no,
    b.pb_pfx_des,
    b.op_name,
    b.op_sname,
    e.dr_cd,
    d.fn_pay_des,
    f.pb_nsho_id,
    h.icd10_dr_cd,
    e.op_asgn_time
    
select * from fnm_pay


select --a.pb_cmp_cd, a.op_hn, a.op_vt_date, a.op_vt_no, a.op_asgn_no, a.fn_doc_no, a.fn_doc_type
a.*
from FNT_RECEPT_HEAD a
left join fnm_pay b on(a.FN_PAY_CD=b.fn_pay_cd)
where b.fn_pay_cd2='S' and a.pb_cmp_cd='1' and a.op_vt_date='2016-12-31' and
a.fn_doc_type='003' and op_hn='2000021256' and op_vt_no=279 and a.fn_pay_sts='' order by idx_hno;

fn_doc_no in ('2017000011','2017000012');

select * from FNT_RECEPT_HEAD where pb_cmp_cd='1' and fn_doc_date='2017-01-01' and fn_doc_type='003' and op_hn='2000021256' and op_vt_no=279

select * from FNT_RECEPT_DETAIL where pb_cmp_cd='1' and fn_doc_date='2017-01-01' and fn_doc_type='003' and fn_doc_no in ('2017000011','2017000012', '2017000027');

select * from FNT_RECEPT_DETAIL_OPD

select * --fn_cd, fn_paid_amt, fn_disc_amt, fn_servchr_amt
from FNT_RECEPT_DETAIL_OPD where pb_cmp_cd='1' and fn_doc_date='2017-01-01'
and fn_doc_type='003' and fn_doc_no in ('2017000011','2017000012', '2017000027')
--group by fn_cd
--order by fn_cd

select * from FNM_CODE

--drop function f_ssd_fn_des_61A

create function f_ssd_fn_des_61A(ifn_cd varchar(20))
returns varchar(255)
LANGUAGE SQL
BEGIN ATOMIC
  return (select fn_desthi from FNM_CODE where fn_cd=ifn_cd fetch first 1 rows only);
end

select * from PHM_DRUG where ph_drug_cd='KY-C-01';

select ph_pri3 from PHM_DRUG_PRICE where ph_drug_cd='/GLO-02' and pb_cmp_cd='1';

select * from fnt_op_keep where pb_cmp_cd='1' and op_vt_date='2017-01-01';

alter table fnm_code add  fn_expssdataxml_cd varchar(20) default '' not null;



create view v_BillItems_first
as

select a.pb_cmp_cd, a.op_vt_date, a.FN_DOC_NO, a.fn_doc_type, a.op_hn, b.fn_trn_date as SvDate, d.op_hn_local, c.fn_expssdata_cd as BillMuad,
a.FN_CD, b.pb_modu_cd, b.pb_req_type, b.pb_req_no, b.pb_req_cd as LCCode,
(case b.pb_modu_cd when 'PHAR' then
(select ph_pri3 from PHM_DRUG_PRICE where ph_drug_cd=b.pb_req_cd and pb_cmp_cd=a.pb_cmp_cd)
else
(a.fn_pay/(case b.pb_req_qty when 0 then 1 else b.pb_req_qty end)) end) as UP,
case b.pb_req_qty when 0 then 1 else b.pb_req_qty end as pb_req_qty,
a.fn_pay as ChargeAmt, a.fn_pay as ChargeUp,
a.fn_pay as ChargeAmount,
f_ssd_item_61A(b.pb_cmp_cd, b.pb_modu_cd, b.pb_req_no, b.pb_req_cd) AS STDCode
,(case b.PB_REQ_TYPE when '' then f_ssd_fn_des_61A(a.FN_CD) else f_ssd_item_des61A(b.pb_cmp_cd, b.pb_modu_cd, b.pb_req_no, b.pb_req_cd) end) DESC
,(case b.pb_modu_cd when 'PHAR' then b.pb_req_no else '' end) as SvRefId--, 'OP1' as ClaimCat
--,f_ssd_item_dir_61A(b.pb_cmp_cd, b.pb_req_no, b.pb_req_cd) as SvRefId, 'OP1' as ClaimCat
--f_ssd_item_des61A(b.pb_cmp_cd, b.pb_modu_cd, b.pb_req_no, b.pb_req_cd)
--fn_cd, fn_paid_amt, fn_disc_amt, fn_servchr_amt
from FNT_RECEPT_DETAIL_OPD a
left join fnt_op_keep b on (a.ref_rec_no=b.recno)
left join fnm_code c on (c.fn_cd=a.fn_cd)
left join opm_pt_local d on(d.op_hn=a.op_hn and a.PB_CMP_CD=d.pb_cmp_cd)
where  a.fn_sts='' and a.pb_cmp_cd='1' and a.op_vt_date='2016-12-31'
and a.fn_doc_type='003' and a.op_hn='2000021256' --and a.fn_sts='' --and fn_doc_no in ('2017000011','2017000012', '2017000027')
order by a.fn_doc_no, b.pb_modu_cd


select * from syscat.views where viewname='SEARCH_SSDATA';

select * from pht_odreq

group by
c.fn_expssdata_cd, a.FN_CD, b.pb_modu_cd, b.pb_req_type, b.pb_req_no, b.pb_req_cd, b.pb_req_qty,
b.pb_cmp_cd, b.pb_modu_cd, b.pb_req_no, b.pb_req_cd
order by int(c.fn_expssdata_cd)
--group by fn_cd
--order by fn_cd

select * from fnm_code

select * from fnt_op_keep

select * from search_ssdata where pb_cmp_cd='1' and op_vt_date='2017-01-01' and op_id_no<>'';


select * from syscat.views where viewname='CHA_EXPSSDATA';




CREATE view CHA_EXPSSDATA
    (
        pb_cmp_cd,
        fn_doc_type,
        fn_paid_amt,
        fn_disc_amt,
        fn_doc_date,
        fn_doc_no,
        fn_expssdata_cd
    ) AS
SELECT
    rd.pb_cmp_cd,
    rd.fn_doc_type,
    sum(rd.fn_paid_amt) AS fn_paid_amt,
    sum(rd.fn_disc_amt) AS fn_disc_amt,
    rd.fn_doc_date,
    rd.fn_doc_no,
    fc.fn_expssdataeee_cd
FROM fnt_recept_detail rd
LEFT JOIN
    fnm_code fc ON (fc.fn_cd=rd.fn_cd)
WHERE fc.fn_expssdata_cd<>''
GROUP BY rd.pb_cmp_cd,
    rd.fn_doc_type,
    rd.fn_doc_date,
    rd.fn_doc_no,
    fc.fn_expssdata_cd
    
    

drop view search_ssdata_xml;

CREATE view search_ssdata_xml
    (
        pb_cmp_cd,
        fn_doc_no,
        fn_doc_type,
        op_hn_ssdata, --op_asgn_time,
        op_hn_local,
        op_id_no,
        op_hn,
        op_vt_date,
        op_vt_no,
        op_asgn_date,
        OP_asgn_no,
        ptname,
        doctor,
        fn_pay_des,
        PB_SSO_ID,
        Amount,
        icd10_dr_cd
    ) AS
SELECT
    a.pb_cmp_cd,
    a.fn_doc_no,
    a.fn_doc_type, --substr(rtrim(ltrim(char(int(substr(c.op_hn_local, 1, 4))+543))), 3, 2)||substr(c.op_hn_local, 6, 5) as op_hn_ssdata,
    --substr(rtrim(ltrim(char(int(substr(c.op_hn_local, 3, 2))))), 3, 2)||substr(c.op_hn_local, 6, 5) as op_hn_ssdata,
    substr(c.op_hn_local, 3, 2)||'-'||substr(c.op_hn_local, 5, 6) AS op_hn_ssdata, --e.op_asgn_time,
    c.op_hn_local,
    b.op_id_no,
    a.op_hn,
    a.op_vt_date,
    a.op_vt_no,
    timestamp(a.op_asgn_date, e.op_asgn_time) AS op_asgn_date,
    a.OP_asgn_no,
    (b.op_name||' '||b.op_sname) AS ptname,
    GETUSER(a.pb_cmp_cd, e.dr_cd) AS doctor,
    d.fn_pay_des, --, sum(f.fn_paid_amt) as fn_paid_amt
    f.pb_nsho_id as PB_SSO_ID,
    sum(g.fn_paid_amt) AS Amount,
    h.icd10_dr_cd
FROM FNT_RECEPT_HEAD a
LEFT JOIN
    opm_pt b ON(a.OP_HN=b.op_hn)
LEFT JOIN
    opm_pt_local c ON(c.pb_cmp_cd=a.pb_cmp_cd
    AND c.op_hn=b.op_hn)
LEFT JOIN
    fnm_pay d ON(d.fn_pay_cd=a.FN_PAY_CD)-- and d.fn_pay_cd2='U')
LEFT JOIN
    opt_assign e ON(e.pb_cmp_cd=a.pb_cmp_cd
    AND e.op_hn=a.op_hn
    AND e.op_vt_date=a.op_vt_date
    AND e.op_vt_no=a.op_vt_no
    AND a.OP_ASGN_DATE=e.op_asgn_date
    AND a.OP_ASGN_NO=e.op_asgn_no) --left join fnt_recept_detail f on (f.pb_cmp_cd=a.pb_cmp_cd and f.fn_doc_type=a.fn_doc_type and f.fn_doc_no=f.fn_doc_no)
LEFT JOIN
    PBM_CMP f ON(f.pb_cmp_cd=a.pb_cmp_cd)
LEFT JOIN
    FNT_RECEPT_DETAIL g ON (g.pb_cmp_cd=a.pb_cmp_cd
    AND g.fn_doc_no=a.fn_doc_no
    AND g.fn_doc_type=a.fn_doc_type)
LEFT JOIN
    pbt_opd_icd10h h ON(h.pb_cmp_cd=a.pb_cmp_cd
    AND h.op_hn=a.op_hn
    AND h.op_vt_date=a.op_vt_date
    AND h.op_vt_no=a.op_vt_no
    AND h.OP_ASGN_DATE=a.op_asgn_date
    AND h.OP_ASGN_NO=a.op_asgn_no)
WHERE --a.PB_CMP_CD='1' and a.OP_VT_DATE='2012-03-30' and
    a.fn_doc_type='003'
    AND a.FN_PAY_STS<>'CANCEL'
    AND d.fn_pay_cd2='S'
    AND
    (
        not h.icd10_dr_cd is null
    ) --and not h.icd10_dr_cd is null --group by a.pb_cmp_cd, a.fn_doc_no, a.fn_doc_type, c.op_hn_local, a.op_hn, a.op_vt_date, a.op_vt_no, a.op_asgn_date, a.OP_asgn_no,
    --b.pb_pfx_des, b.op_name, b.op_sname, e.dr_cd
    --order by a.op_vt_date, a.op_vt_no, a.op_asgn_date, a.OP_asgn_no
GROUP BY a.pb_cmp_cd,
    a.fn_doc_no,
    a.fn_doc_type,
    c.op_hn_local,
    c.op_hn_local,
    c.op_hn_local,
    b.op_id_no,
    a.op_hn,
    a.op_vt_date,
    a.op_vt_no,
    a.op_asgn_date,
    a.OP_asgn_no,
    b.pb_pfx_des,
    b.op_name,
    b.op_sname,
    e.dr_cd,
    d.fn_pay_des,
    f.pb_nsho_id,
    h.icd10_dr_cd,
    e.op_asgn_time
    
select * from PBM_CMP
    
select * from search_ssdata_xml where pb_cmp_cd='1' and op_vt_date='2017-01-01';


select * from IPT_VISIT where ip_cmp_cd='1' and ip_an='2017009484';

update IPT_VISIT set ip_dischr_type_cd='A', ip_dischr_sts_cd='B' where ip_cmp_cd='1' and ip_an='2017009484';

select * from IPT_VISIT where ip_cmp_cd='1' and ip_an='2017009481';

select * from opm_pt where pb_cmp_cd='14' and op_hn='2004012900';

select * from PBT_OPD_ICD10H where pb_cmp_cd='14' and op_vt_date='2018-01-23';-- and op_hn='2004012900'

select * from PBT_OPD_ICD10H where pb_cmp_cd='14' and date(pb_now)='2018-01-22' order by op_vt_no;

select * from PBT_OPD_ICD10D where pb_cmp_cd='14' and op_vt_date='2018-01-22';

select * from PBM_ICD10 where pb_icd10_cd='Z917';





select * from search_ssdata_xml where pb_cmp_cd='1' and op_vt_date='2018-01-24' and (op_id_no<>'' or not op_id_no is null)  and not icd10_dr_cd is null  order by op_vt_date, op_vt_no, op_asgn_date, op_asgn_no;

select * from V_CHACHT_F13_NEW_1_L1 where OP_VT_DATE BETWEEN '2017-10-17' AND '2017-10-17'  AND PB_CMP_CD ='1' and op_hn_local='2017031435' ORDER BY OP_VT_DATE, OP_VT_NO ;


select * from syscat.views where viewname='V_CHACHT_F13_NEW_1_L1';

select * from syscat.views where viewname='V_CHACHT_F13_NEW_L1';

create view V_CHACHT_F13_NEW_1_L1(pb_cmp_cd,
        op_hn_local,
        op_vt_date,
        fn_changeitem_cd,
        FN_PAID_AMT,
        op_id_no,
        op_vt_no)
as
select pb_cmp_cd,
        op_hn_local,
        op_vt_date,
        fn_changeitem_cd,
        sum(FN_PAID_AMT),
        op_id_no,
        op_vt_no
        from V_CHACHT_F13_NEW_L1
        group by pb_cmp_cd,
        op_hn_local,
        op_vt_date,
        fn_changeitem_cd,
        op_id_no,
        op_vt_no


CREATE view V_CHACHT_F13_NEW_L1
    (
        pb_cmp_cd,
        op_hn_local,
        --op_asgn_date,
        OP_VT_DATE,
        OP_VT_NO,
        fn_changeitem_cd,
        FN_PAID_AMT,
        op_id_no,
        --op_asgn_no,
        fn_pay_cd,
        dr_cd--,
        --FN_DOC_TYPE,
        --pb_cmp_sts
    ) AS
    
SELECT
    a.pb_cmp_cd,
    s.op_hn_local,
    a.OP_VT_DATE,
    a.OP_VT_NO,
    --a.op_asgn_date,
    case (f.pb_req_cd) when 'OPD099' then '91' else g.fn_changeitem_cd end as fn_changeitem_cd,
    sum(f.fn_amt) AS FN_PAID_AMT,
    h.op_id_no,
    --a.op_asgn_no,
    a.fn_pay_cd,
    x.dr_cd--,
    --a.FN_DOC_TYPE,
    --c.pb_cmp_sts
FROM FNT_RECEPT_HEAD a--where pb_cmp_cd='1' and op_hn='2007026213' and op_vt_date='2013-10-05'
LEFT JOIN
    FNT_RECEPT_DETAIL_opd b ON(a.PB_CMP_CD=b.pb_cmp_cd
    AND a.FN_DOC_NO=b.FN_DOC_NO
    AND a.FN_DOC_Type=b.FN_DOC_Type)
LEFT JOIN
    fnm_pay c ON(c.fn_pay_cd=a.fn_pay_cd)
--LEFT JOIN
--    fnm_code d ON(d.fn_pay_cd=a.fn_pay_cd)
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
WHERE --a.pb_cmp_cd='1' and a.op_hn='2007026213' and a.op_asgn_date='2013-10-05' and
    a.fn_pay_sts=''
    AND a.FN_DOC_TYPE='003'
    AND c.fn_pay_cd2='U' --AND c.pb_cmp_sts='' --and f.pb_req_qty<>0
    and a.OP_VT_DATE = '2017-10-17'
    and s.op_hn_local='2017031435'
    --AND x.dr_cd<>'NODOC'
    and not g.fn_cd in ('111402', '111407')
GROUP BY a.pb_cmp_cd,
    s.op_hn_local,
    h.op_id_no,
    --a.op_asgn_no,
    a.fn_pay_cd,
    --a.op_asgn_date,
    g.fn_changeitem_cd,
    x.dr_cd,
    f.pb_req_cd,
    a.OP_VT_DATE,
    a.OP_VT_NO
    
select * from FNT_OP_KEEP where pb_cmp_cd='1' and OP_VT_DATE = '2017-10-17'
    and op_hn='2017115957'

select * from syscat.views where viewname='V_CHAD_F13_NEW_2_1_1_L1';

create view V_CHAD_F13_NEW_2_1_1_L1
as
select * from V_CHAD_F13_NEW_2_1_L1 where fn_changeitem_cd in ('21', '61', '71', '81', '91', 'A1', 'D1', 'E1', 'C1', '51', 'H1')


select * from syscat.views where viewname='V_CHAD_F13_NEW_2_1_L1';

CREATE view V_CHAD_F13_NEW_2_1_L1
    (
        pb_cmp_cd,
        op_hn_local,
        --op_asgn_date,
        op_vt_date,
        op_vt_no,
        fn_changeitem_cd,
        FN_PAID_AMT,
        op_id_no,
        --op_asgn_no,
        --fn_pay_cd,
        qty,
        clinic,
        itemcode
    ) AS
SELECT
    distinct
    a.pb_cmp_cd,
    s.op_hn_local,
    a.op_vt_date,
    a.op_vt_no,
    --a.op_asgn_date,
    --g.fn_changeitem_cd, --sum(b.fn_pay) AS FN_PAID_AMT,
    case (f.pb_req_cd) when 'OPD099' then '91' else g.fn_changeitem_cd end as fn_changeitem_cd,
    --case (g.fn_cd) when '111200' then 50 else sum(f.fn_amt) end AS FN_PAID_AMT,
    sum(f.fn_amt) AS FN_PAID_AMT,
    h.op_id_no,
    --a.op_asgn_no,
    --a.fn_pay_cd,
    (
    CASE
        WHEN f.pb_req_qty=0
        THEN 1
        ELSE f.pb_req_qty
    END
    ) AS qty,
    fn_clinic_nhso(x.PB_DEP_CD) AS clinic,
    case (g.fn_cd) when '111200' then '55020'
    --when '111204' then 'A0064'
    when '111204' then 'OPD204'
    when '120200' then 'OPD200'
    when '120111' then 'OPD200'
    when '120101' then 'OPD200'
    when '111203' then '55020'
    when '111200' then '55020'
    --when '111404' then 'OPD404'
    when '120102' then 'OPD200'
    --when '220000' then 'OPD220'
    when '120104' then 'OPD104'
    --when '111401' then 'OPD401'
    when '111203' then '55020'
    when '120101' then 'OPD200'
    --when '111407' then 'OPD407'
          --when '120102' then '120101'
      --when '111209' then '120101'
      --when '120103' then '120101'
      --when '120136' then '120101'
    else v_chad_item(f.pb_cmp_cd, f.pb_modu_cd, f.pb_req_no, f.pb_req_cd) end AS itemcode--,
    --d.fn_cd
    --f.pb_req_type,
    --f.fn_ref_no
FROM FNT_RECEPT_HEAD a--where pb_cmp_cd='1' and op_hn='2007026213' and op_vt_date='2013-10-05'
LEFT JOIN
    FNT_RECEPT_DETAIL_opd b ON(a.PB_CMP_CD=b.pb_cmp_cd
    AND a.FN_DOC_NO=b.FN_DOC_NO
    AND a.fn_doc_type=b.fn_doc_type)
LEFT JOIN
    fnm_pay c ON(c.fn_pay_cd=a.fn_pay_cd)
LEFT JOIN
    fnm_code d ON(d.fn_pay_cd=a.fn_pay_cd)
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
    a.fn_pay_sts=''
    AND a.FN_DOC_TYPE='003'
    AND c.fn_pay_cd2='U' --AND c.pb_cmp_sts='' --and f.pb_req_qty<>0
    and not g.fn_cd in ('111402', '111407')
    --AND g.fn_changeitem_cd in ('21', '61', '71', '81', '91', 'A1', 'D1', 'E1') --AND f.pb_req_qty=1 --and a.PB_CMP_CD='1'
    --AND
--    ( ------- -
--        (f.fn_ref_no<>'' OR f.fn_ref_no is null)
--        or f.pb_req_type<>''-- OR f.pb_req_type is null
--        OR f.pb_req_no<>''
--    ) --and f.op_hn='1992005514'
    --and a.pb_cmp_cd='1'
    --and a.op_vt_date='2016-10-01'
    --and b.fn_cd='111200'
GROUP BY a.pb_cmp_cd,
    s.op_hn_local,
    h.op_id_no,
    a.op_vt_date,
    a.op_vt_no,
    --a.op_asgn_no,
    a.fn_pay_cd,
    --a.op_asgn_date,
    g.fn_changeitem_cd,
    f.pb_req_qty,
    x.PB_DEP_CD,
    d.fn_cd,
    g.fn_cd,
    f.pb_cmp_cd, f.pb_modu_cd, f.pb_req_no,
    f.pb_req_cd-- ,
    --    f.pb_req_type,
    --  f.fn_ref_no
having sum(f.fn_amt)>0

--drop view V_CHAD_F13_NEW_2_1_1_L1_1;

create view V_CHAD_F13_NEW_2_1_1_L1_1
as
select pb_cmp_cd, op_hn_local, op_vt_date, op_vt_no,
(case fn_changeitem_cd when '01200' then  '01500'
when '01500' then '01500'
when '00100' then '01500'
when '01100' then '01500'
else fn_changeitem_cd end) as fn_changeitem_cd, op_id_no, qty, clinic, itemcode, sum(fn_paid_amt) as fn_paid_amt
from V_CHAD_F13_NEW_2_1_1_L1 --where pb_cmp_cd='1' and op_hn_local='2017031435' and op_vt_date='2017-10-17'
group by pb_cmp_cd, op_hn_local, op_vt_date, op_vt_no, fn_changeitem_cd, op_id_no, qty, clinic, itemcode

create view V_CHAD_F13_NEW_2_2_1_L1
as
select * from V_CHAD_F13_NEW_2_2_L1 where fn_changeitem_cd in --('21', '61', '71', '81', '91', 'A1', 'D1', 'E1')
('21', '61', '71', '81', '91', 'A1', 'D1', 'E1', 'C1', '51', 'H1')

select * from syscat.views where viewname='V_CHAD_F13_NEW_2_2_L1';

select * from syscat.views where viewname='V_CHAD_F13_NEW_2_2_1_L1';

create view V_CHAD_F13_NEW_2_2_1_L1_1
as
select pb_cmp_cd, op_hn_local, op_vt_date, op_vt_no,
(case fn_changeitem_cd when '01200' then  '01500'
when '01500' then '01500'
when '00100' then '01500'
when '01100' then '01500'
else fn_changeitem_cd end) as fn_changeitem_cd, op_id_no, qty, clinic, itemcode, sum(fn_paid_amt) as fn_paid_amt
from V_CHAD_F13_NEW_2_2_1_L1 --where pb_cmp_cd='1' and op_hn_local='2017031435' and op_vt_date='2017-10-17'
group by pb_cmp_cd, op_hn_local, op_vt_date, op_vt_no, fn_changeitem_cd, op_id_no, qty, clinic, itemcode



select * from V_CHAD_F13_NEW_2_1_1_L1_1 where pb_cmp_cd='1' and op_vt_date='2017-10-01' and op_hn_local='2011018906';

select * from syscat.functions where funcname='FN_CLINIC_NHSO';

create function fn_clinic_nhso(dep_ varchar(20))
RETURNS varchar(5)
LANGUAGE SQL
BEGIN ATOMIC
  declare dep varchar(20);
  declare result varchar(5);
  set dep = rtrim(ltrim(dep_));
  set result = '09900';
  if dep='332'
     then
         set result = '00100';
     elseif dep='313' then
         set result = '00200';
     elseif dep='334' then
         set result = '00300';
     elseif dep='310' then
         set result = '00500';
     elseif dep='314' then
         set result = '00700';
     elseif dep='312' then
         set result = '00800';
     elseif dep='315' then
         set result = '01000';
     elseif dep='317' then
         set result = '01100';
     elseif dep='333' then
         set result = '01200';
     elseif dep='316' then
         set result = '01300';
     elseif dep='850' then
         set result = '01500';
     elseif dep='311' then
         set result = '01900';
     else
         set result = '09900';
  end if;
  return result;
end


select * from FNT_OP_KEEP where pb_cmp_cd='1' and op_hn='2017115872' and op_vt_date='2017-10-17';

select * from FNT_RECEPT_DETAIL_OPD where pb_cmp_cd='1' and op_hn='2017115872' and op_vt_date='2017-10-17';

select * from syscat.views where viewname='V_CHAD_F13_NEW_2_1_1_L1_1';

select * from LBM_CODE where lb_cd='M008';

create view V_CHAD_F13_NEW_2_1_1_L1_1
as
select pb_cmp_cd, op_hn_local, op_vt_date, op_vt_no,
(case fn_changeitem_cd when '01200' then  '01500'
when '01500' then '01500'
when '00100' then '01500'
when '01100' then '01500'
else fn_changeitem_cd end) as fn_changeitem_cd, op_id_no, qty, clinic, itemcode, sum(fn_paid_amt) as fn_paid_amt
from V_CHAD_F13_NEW_2_1_1_L1 --where pb_cmp_cd='1' and op_hn_local='2017031435' and op_vt_date='2017-10-17'
group by pb_cmp_cd, op_hn_local, op_vt_date, op_vt_no, fn_changeitem_cd, op_id_no, qty, clinic, itemcode

select * from syscat.views where viewname='V_CHAD_F13_NEW_2_1_1_L1';

create view V_CHAD_F13_NEW_2_1_1_L1
as
select * from V_CHAD_F13_NEW_2_1_L1 where fn_changeitem_cd in ('21', '61', '71', '81', '91', 'A1', 'D1', 'E1', 'C1', '51', 'H1')

select * from FNT_RECEPT_DETAIL_opd

select * from syscat.views where viewname='V_CHAD_F13_NEW_2_1_L1';

select b.*
FROM FNT_RECEPT_HEAD a--where pb_cmp_cd='1' and op_hn='2007026213' and op_vt_date='2013-10-05'
LEFT JOIN
    FNT_RECEPT_DETAIL_opd b ON(a.PB_CMP_CD=b.pb_cmp_cd
    AND a.FN_DOC_NO=b.FN_DOC_NO
    AND a.fn_doc_type=b.fn_doc_type and b.fn_sts='')
LEFT JOIN
    FNT_OP_KEEP f ON(f.recno=b.ref_rec_no)
where a.pb_cmp_cd='1' and a.op_vt_date='2017-10-17' and a.op_hn='2017115872'


CREATE view V_CHAD_F13_NEW_2_1_L1
    (
        pb_cmp_cd,
        op_hn_local,
        --op_asgn_date,
        op_vt_date,
        op_vt_no,
        fn_changeitem_cd,
        FN_PAID_AMT,
        op_id_no,
        --op_asgn_no,
        --fn_pay_cd,
        qty,
        clinic,
        itemcode
    ) AS
    
SELECT
    a.pb_cmp_cd,
    s.op_hn_local,
    a.op_vt_date,
    a.op_vt_no,
    --a.op_asgn_date,
    --g.fn_changeitem_cd, --sum(b.fn_pay) AS FN_PAID_AMT,
    --case (f.pb_req_cd) when 'OPD099' then '91' else g.fn_changeitem_cd end as fn_changeitem_cd,
    --case (g.fn_cd) when '111200' then 50 else sum(f.fn_amt) end AS FN_PAID_AMT,
    --sum(f.fn_amt) AS FN_PAID_AMT,
    f.fn_amt,
    h.op_id_no,
    --a.op_asgn_no,
    --a.fn_pay_cd,
    (
    CASE
        WHEN f.pb_req_qty=0
        THEN 1
        ELSE f.pb_req_qty
    END
    ) AS qty
    --fn_clinic_nhso(x.PB_DEP_CD) AS clinic,
--    case (g.fn_cd) when '111200' then '55020'
--    --when '111204' then 'A0064'
--    when '111204' then 'OPD204'
--    when '120200' then 'OPD200'
--    when '120111' then 'OPD200'
--    when '120101' then 'OPD200'
--    when '111203' then '55020'
--    when '111200' then '55020'
--    --when '111404' then 'OPD404'
--    when '120102' then 'OPD200'
--    --when '220000' then 'OPD220'
--    when '120104' then 'OPD104'
--    --when '111401' then 'OPD401'
--    when '111203' then '55020'
--    when '120101' then 'OPD200'
--    --when '111407' then 'OPD407'
--          --when '120102' then '120101'
--      --when '111209' then '120101'
--      --when '120103' then '120101'
--      --when '120136' then '120101'
--    else v_chad_item(f.pb_cmp_cd, f.pb_modu_cd, f.pb_req_no, f.pb_req_cd) end AS itemcode--,
    --d.fn_cd
    --f.pb_req_type,
    --f.fn_ref_no
FROM FNT_RECEPT_HEAD a--where pb_cmp_cd='1' and op_hn='2007026213' and op_vt_date='2013-10-05'
LEFT JOIN
    FNT_RECEPT_DETAIL_opd b ON(a.PB_CMP_CD=b.pb_cmp_cd
    AND a.FN_DOC_NO=b.FN_DOC_NO
    AND a.fn_doc_type=b.fn_doc_type and b.fn_sts='')
LEFT JOIN
    fnm_pay c ON(c.fn_pay_cd=a.fn_pay_cd)
LEFT JOIN
    fnm_code d ON(d.fn_pay_cd=a.fn_pay_cd)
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
    a.fn_pay_sts=''
    --AND a.FN_DOC_TYPE='003'
    --AND c.fn_pay_cd2='U' --AND c.pb_cmp_sts='' --and f.pb_req_qty<>0
    and not g.fn_cd in ('111402', '111407')
    and a.pb_cmp_cd='1' and a.op_vt_date='2017-10-17' and a.op_hn='2017115872'
    --AND g.fn_changeitem_cd in ('21', '61', '71', '81', '91', 'A1', 'D1', 'E1') --AND f.pb_req_qty=1 --and a.PB_CMP_CD='1'
    --AND
--    ( ------- -
--        (f.fn_ref_no<>'' OR f.fn_ref_no is null)
--        or f.pb_req_type<>''-- OR f.pb_req_type is null
--        OR f.pb_req_no<>''
--    ) --and f.op_hn='1992005514'
    --and a.pb_cmp_cd='1'
    --and a.op_vt_date='2016-10-01'
    --and b.fn_cd='111200'
--group by a.pb_cmp_cd,
--    s.op_hn_local,
--    h.op_id_no,
--    a.op_vt_date,
--    a.op_vt_no,
--    --a.op_asgn_no,
--    a.fn_pay_cd,
--    --a.op_asgn_date,
--    g.fn_changeitem_cd,
--    f.pb_req_qty,
--    x.pb_dep_cd,
--    d.fn_cd,
--    g.fn_cd,
--    f.pb_cmp_cd, f.pb_modu_cd, f.pb_req_no,
--    f.pb_req_cd-- ,
--    --    f.pb_req_type,
--    --  f.fn_ref_no
--having sum(f.fn_amt)>0



select * from V_CHACHT_F13_NEW_1_L1 where pb_cmp_cd='1' and op_hn_local='2017031384' and op_vt_date='2017-10-17';

select * from V_CHAD_F13_NEW_2_1_1_L1_1 where pb_cmp_cd='1' and op_vt_date='2017-10-17' and op_hn_local='2017031384';

select * from syscat.views where viewname='V_CHAD_F13_NEW_2_1_1_L1_1';

create view V_CHAD_F13_NEW_2_1_1_L1_1
as
select pb_cmp_cd, op_hn_local, op_vt_date, op_vt_no,
(case fn_changeitem_cd when '01200' then  '01500'
when '01500' then '01500'
when '00100' then '01500'
when '01100' then '01500'
else fn_changeitem_cd end) as fn_changeitem_cd, op_id_no, qty, clinic, itemcode, sum(fn_paid_amt) as fn_paid_amt
from V_CHAD_F13_NEW_2_1_1_L1 --where pb_cmp_cd='1' and op_hn_local='2017031435' and op_vt_date='2017-10-17'
group by pb_cmp_cd, op_hn_local, op_vt_date, op_vt_no, fn_changeitem_cd, op_id_no, qty, clinic, itemcode

select * from V_CHAD_F13_NEW_2_1_1_L1

drop view V_CHAD_F13_NEW_2_1_1_L1_1;

create view V_CHAD_F13_NEW_2_1_1_L1_1
as
select pb_cmp_cd, op_hn_local, op_vt_date, op_vt_no,
--(case fn_changeitem_cd when '01200' then  '01500'
--when '01500' then '01500'
--when '00100' then '01500'
--when '01100' then '01500'
--else fn_changeitem_cd end) as
fn_changeitem_cd, op_id_no, qty, clinic, itemcode, sum(fn_paid_amt) as fn_paid_amt
from V_CHAD_F13_NEW_2_1_1_L1 --where pb_cmp_cd='1' and op_hn_local='2017031435' and op_vt_date='2017-10-17'
group by pb_cmp_cd, op_hn_local, op_vt_date, op_vt_no, fn_changeitem_cd, op_id_no, qty, clinic, itemcode


select * from syscat.views where viewname='V_CHAD_F13_NEW_2_1_1_L1_1';

select * from V_CHAD_F13_NEW_2_1_1_L1_1 where pb_cmp_cd='1' and op_hn_local='2014005979' and op_vt_date='2017-10-17';

select * from syscat.views where viewname='V_CHAD_F13_NEW_2_1_1_L1';


select * from syscat.views where viewname='V_CHAD_F13_NEW_2_1_L1';

create view V_CHAD_F13_NEW_2_1_1_L1
as
select * from V_CHAD_F13_NEW_2_1_L1 where fn_changeitem_cd in ('21', '61', '71', '81', '91', 'A1', 'D1', 'E1', 'C1', '51', 'H1')

drop view V_CHAD_F13_NEW_2_1_L1;

CREATE view V_CHAD_F13_NEW_2_1_L1
    (
        pb_cmp_cd,
        op_hn_local,
        --op_asgn_date,
        op_vt_date,
        op_vt_no,
        fn_changeitem_cd,
        FN_PAID_AMT,
        op_id_no,
        --op_asgn_no,
        --fn_pay_cd,
        qty,
        clinic,
        itemcode
    ) AS
SELECT
--    distinct
    a.pb_cmp_cd,
    s.op_hn_local,
    a.op_vt_date,
    a.op_vt_no,
    --a.op_asgn_date,
    --g.fn_changeitem_cd, --sum(b.fn_pay) AS FN_PAID_AMT,
    case (f.pb_req_cd) when 'OPD099' then '91' else g.fn_changeitem_cd end as fn_changeitem_cd,
    --case (g.fn_cd) when '111200' then 50 else sum(f.fn_amt) end AS FN_PAID_AMT,
    sum(f.fn_amt) AS FN_PAID_AMT,
    h.op_id_no,
    --a.op_asgn_no,
    --a.fn_pay_cd,
    (
    CASE
        WHEN f.pb_req_qty=0
        THEN 1
        ELSE f.pb_req_qty
    END
    ) AS qty,
    fn_clinic_nhso(x.PB_DEP_CD) AS clinic,
    case (g.fn_cd) when '111200' then '55020'
    --when '111204' then 'A0064'
    when '111204' then 'OPD204'
    when '120200' then 'OPD200'
    when '120111' then 'OPD200'
    when '120101' then 'OPD200'
    when '111203' then '55020'
    when '111200' then '55020'
    --when '111404' then 'OPD404'
    when '120102' then 'OPD200'
    --when '220000' then 'OPD220'
    when '120104' then 'OPD104'
    --when '111401' then 'OPD401'
    when '111203' then '55020'
    when '120101' then 'OPD200'
    --when '111407' then 'OPD407'
          --when '120102' then '120101'
      --when '111209' then '120101'
      --when '120103' then '120101'
      --when '120136' then '120101'
    else v_chad_item(f.pb_cmp_cd, f.pb_modu_cd, f.pb_req_no, f.pb_req_cd) end AS itemcode--,
    --d.fn_cd
    --f.pb_req_type,
    --f.fn_ref_no
FROM FNT_RECEPT_HEAD a--where pb_cmp_cd='1' and op_hn='2007026213' and op_vt_date='2013-10-05'
LEFT JOIN
    FNT_RECEPT_DETAIL_opd b ON(a.PB_CMP_CD=b.pb_cmp_cd
    AND a.FN_DOC_NO=b.FN_DOC_NO
    AND a.fn_doc_type=b.fn_doc_type)
LEFT JOIN
    fnm_pay c ON(c.fn_pay_cd=a.fn_pay_cd)
LEFT JOIN
    fnm_code d ON(d.fn_pay_cd=a.fn_pay_cd)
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
    a.fn_pay_sts=''
    AND a.FN_DOC_TYPE='003'
    AND c.fn_pay_cd2='U' --AND c.pb_cmp_sts='' --and f.pb_req_qty<>0
    and not g.fn_cd in ('111402', '111407')
    --AND g.fn_changeitem_cd in ('21', '61', '71', '81', '91', 'A1', 'D1', 'E1') --AND f.pb_req_qty=1 --and a.PB_CMP_CD='1'
    --AND
--    ( ------- -
--        (f.fn_ref_no<>'' OR f.fn_ref_no is null)
--        or f.pb_req_type<>''-- OR f.pb_req_type is null
--        OR f.pb_req_no<>''
--    ) --and f.op_hn='1992005514'
    --and a.pb_cmp_cd='1'
    --and a.op_vt_date='2016-10-01'
    --and b.fn_cd='111200'
GROUP BY a.pb_cmp_cd,
    s.op_hn_local,
    h.op_id_no,
    a.op_vt_date,
    a.op_vt_no,
    --a.op_asgn_no,
    a.fn_pay_cd,
    --a.op_asgn_date,
    g.fn_changeitem_cd,
    f.pb_req_qty,
    x.PB_DEP_CD,
    d.fn_cd,
    g.fn_cd,
    f.pb_cmp_cd, f.pb_modu_cd, f.pb_req_no,
    f.pb_req_cd-- ,
    --    f.pb_req_type,
    --  f.fn_ref_no
having sum(f.fn_amt)>0



select * from syscat.views where viewname='V_CHAD_F13_NEW_2_2_1_L1_1';

drop view V_CHAD_F13_NEW_2_2_1_L1_1;
create view V_CHAD_F13_NEW_2_2_1_L1_1
as
select pb_cmp_cd, op_hn_local, op_vt_date, op_vt_no,
--(case fn_changeitem_cd when '01200' then  '01500'
--when '01500' then '01500'
--when '00100' then '01500'
--when '01100' then '01500'
--else fn_changeitem_cd end) as
fn_changeitem_cd, op_id_no, qty, clinic, itemcode, sum(fn_paid_amt) as fn_paid_amt
from V_CHAD_F13_NEW_2_2_1_L1 --where pb_cmp_cd='1' and op_hn_local='2017031435' and op_vt_date='2017-10-17'
group by pb_cmp_cd, op_hn_local, op_vt_date, op_vt_no, fn_changeitem_cd, op_id_no, qty, clinic, itemcode

select * from syscat.views where viewname='V_CHAD_F13_NEW_2_2_1_L1';

create view V_CHAD_F13_NEW_2_2_1_L1
as
select * from V_CHAD_F13_NEW_2_2_L1 where fn_changeitem_cd in --('21', '61', '71', '81', '91', 'A1', 'D1', 'E1')
('21', '61', '71', '81', '91', 'A1', 'D1', 'E1', 'C1', '51', 'H1')

select * from syscat.views where viewname='V_CHAD_F13_NEW_2_2_L1';

select * from V_CHAD_F13_NEW_2_2_1_L1_1 where pb_cmp_cd='1' and op_hn_local='2014005979' and op_vt_date='2017-10-17';

select * from syscat.views where viewname='V_CHAD_F13_NEW_2_2_1_L1';


drop view V_CHAD_F13_NEW_2_2_1_L1;
create view V_CHAD_F13_NEW_2_2_1_L1
as
select * from V_CHAD_F13_NEW_2_2_L1 where fn_changeitem_cd in --('21', '61', '71', '81', '91', 'A1', 'D1', 'E1')
('21', '61', '71', '81', '91', 'A1', 'D1', 'E1', 'C1', '51', 'H1')

select * from syscat.views where viewname='V_CHAD_F13_NEW_2_2_L1';


drop view V_CHAD_F13_NEW_2_2_L1;
CREATE view V_CHAD_F13_NEW_2_2_L1
    (
        pb_cmp_cd,
        op_hn_local,
        op_vt_date,
        op_vt_no,
        fn_changeitem_cd,
        FN_PAID_AMT,
        op_id_no,
        qty,
        clinic,
        itemcode
    ) AS
SELECT
--    distinct
    a.pb_cmp_cd,
    s.op_hn_local,
    a.op_vt_date,
    a.op_vt_no,
    case (f.pb_req_cd) when 'OPD099' then '91' else g.fn_changeitem_cd end as fn_changeitem_cd,
    sum(f.fn_amt) AS FN_PAID_AMT,
    h.op_id_no,
    (
    CASE
        WHEN f.pb_req_qty=0
        THEN 1
        ELSE f.pb_req_qty
    END
    ) AS qty,
    fn_clinic_nhso(x.PB_DEP_CD) AS clinic,
    case (g.fn_cd) when '111200' then '55020'
    when '111204' then 'OPD204'
    when '120200' then 'OPD200'
    when '120111' then 'OPD200'
    when '120101' then 'OPD200'
    when '111203' then '55020'
    when '111200' then '55020'
    --when '111404' then 'OPD404'
    when '120102' then 'OPD200'
    --when '220000' then 'OPD220'
    when '120104' then 'OPD104'
    --when '111401' then 'OPD401'
    when '111203' then '55020'
    when '120101' then 'OPD200'
    --else f.pb_req_cd end AS itemcode--,
    else v_chad_item(f.pb_cmp_cd, f.pb_modu_cd, f.pb_req_no, f.pb_req_cd) end AS itemcode--,
FROM FNT_RECEPT_HEAD a--where pb_cmp_cd='1' and op_hn='2007026213' and op_vt_date='2013-10-05'
LEFT JOIN
    FNT_RECEPT_DETAIL_opd b ON(a.PB_CMP_CD=b.pb_cmp_cd
    AND a.FN_DOC_NO=b.FN_DOC_NO
    AND a.fn_doc_type=b.fn_doc_type)
LEFT JOIN
    fnm_pay c ON(c.fn_pay_cd=a.fn_pay_cd)
LEFT JOIN
    fnm_code d ON(d.fn_pay_cd=a.fn_pay_cd)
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
    a.fn_pay_sts=''
    AND a.FN_DOC_TYPE='002'
    AND c.fn_pay_cd2='U' --AND c.pb_cmp_sts='' --and f.pb_req_qty<>0
    and a.FN_PAY_CD='??'
    and not g.fn_cd in ('111402', '111407')
    --AND g.fn_changeitem_cd in ('21', '61', '71', '81', '91', 'A1', 'D1', 'E1') --AND f.pb_req_qty=1 --and a.PB_CMP_CD='1'
    --AND
--    ( ------- -
--        (f.fn_ref_no<>'' OR f.fn_ref_no is null)
--        or f.pb_req_type<>''-- OR f.pb_req_type is null
--        OR f.pb_req_no<>''
--    ) --and f.op_hn='1992005514'
    --and a.pb_cmp_cd='1'
    --and a.op_vt_date='2016-10-01'
    --and b.fn_cd='111200'
GROUP BY a.pb_cmp_cd,
    s.op_hn_local,
    h.op_id_no,
    a.op_vt_date,
    a.op_vt_no,
    --a.op_asgn_no,
    a.fn_pay_cd,
    --a.op_asgn_date,
    g.fn_changeitem_cd,
    f.pb_req_qty,
    x.PB_DEP_CD,
    d.fn_cd,
    g.fn_cd,
    f.pb_cmp_cd,
    f.pb_modu_cd,
    f.pb_req_no,
    f.pb_req_cd-- ,
    --    f.pb_req_type,
    --  f.fn_ref_no
having sum(f.fn_amt)>0

select * from syscat.procedures where Procschema='DB2ADMIN';

CREATE PROCEDURE DB2ADMIN.GENARATE_FULL(IN IN_COMPANY VARCHAR(20), IN IN_PB_RUN_CD VARCHAR(20), in CX_TYPE varchar(20), OUT OUT_NO VARCHAR(50))
LANGUAGE SQL
BEGIN
  DECLARE NO_TEMP INTEGER;
  DECLARE STS_TEMP VARCHAR(20);
  DECLARE YEAR_TEMP VARCHAR(4);
  DECLARE PB_RUN_YR_TEMP VARCHAR(4);
  DECLARE PB_RUN_DATE_TEMP TIMESTAMP;
  DECLARE CURRENT_DATETIME TIMESTAMP;
  SELECT PB_RUN_NO INTO NO_TEMP FROM PBM_CTRL_DETAIL WHERE PB_CMP_CD=IN_COMPANY AND PB_RUN_CD=IN_PB_RUN_CD;
  SELECT A.PB_UPDATE_STS, CHAR(B.PB_RUN_YR), CHAR(YEAR(CURRENT TIMESTAMP)), B.PB_RUN_DATE, CURRENT TIMESTAMP AS DATATIME1
     INTO STS_TEMP, PB_RUN_YR_TEMP, YEAR_TEMP, PB_RUN_DATE_TEMP, CURRENT_DATETIME
     FROM  PBM_CTRL A INNER JOIN PBM_CTRL_DETAIL B ON(B.PB_RUN_CD = A.PB_RUN_CD)
     WHERE B.PB_CMP_CD = IN_COMPANY AND B.PB_RUN_CD=IN_PB_RUN_CD;
  IF (STS_TEMP='Y') THEN
    IF (PB_RUN_YR_TEMP<>YEAR_TEMP) THEN
      SET NO_TEMP=1;
      SET PB_RUN_YR_TEMP=YEAR_TEMP;
      UPDATE PBM_CTRL_DETAIL SET PB_RUN_NO=2, PB_RUN_YR=INT(PB_RUN_YR_TEMP), PB_RUN_DATE=CURRENT TIMESTAMP WHERE PB_CMP_CD=IN_COMPANY AND PB_RUN_CD=IN_PB_RUN_CD;
    ELSE
      UPDATE PBM_CTRL_DETAIL SET PB_RUN_NO=PB_RUN_NO+1, PB_RUN_DATE=CURRENT TIMESTAMP WHERE PB_CMP_CD=IN_COMPANY AND PB_RUN_CD=IN_PB_RUN_CD;
    END IF;
  ELSEIF (STS_TEMP='E') THEN
    IF (MONTH(PB_RUN_DATE_TEMP)<MONTH(CURRENT_DATETIME)) THEN
      SET NO_TEMP=1;
      UPDATE PBM_CTRL_DETAIL SET PB_RUN_NO=2, PB_RUN_DATE=CURRENT TIMESTAMP WHERE PB_CMP_CD=IN_COMPANY AND PB_RUN_CD=IN_PB_RUN_CD;
    ELSE
      UPDATE PBM_CTRL_DETAIL SET PB_RUN_NO=PB_RUN_NO+1, PB_RUN_DATE=CURRENT TIMESTAMP WHERE PB_CMP_CD=IN_COMPANY AND PB_RUN_CD=IN_PB_RUN_CD;
    END IF;
  ELSEIF (STS_TEMP='D') THEN

    IF (YEAR(PB_RUN_DATE_TEMP)<YEAR(CURRENT_DATETIME)) THEN
      SET NO_TEMP=1;
      UPDATE PBM_CTRL_DETAIL SET PB_RUN_NO=2, PB_RUN_DATE=CURRENT TIMESTAMP WHERE PB_CMP_CD=IN_COMPANY AND PB_RUN_CD=IN_PB_RUN_CD;
    ELSEIF (MONTH(PB_RUN_DATE_TEMP)<MONTH(CURRENT_DATETIME)) THEN
      SET NO_TEMP=1;
      UPDATE PBM_CTRL_DETAIL SET PB_RUN_NO=2, PB_RUN_DATE=CURRENT TIMESTAMP WHERE PB_CMP_CD=IN_COMPANY AND PB_RUN_CD=IN_PB_RUN_CD;
    ELSEIF (DAY(PB_RUN_DATE_TEMP)<DAY(CURRENT_DATETIME)) THEN
      SET NO_TEMP=1;
      UPDATE PBM_CTRL_DETAIL SET PB_RUN_NO=2, PB_RUN_DATE=CURRENT TIMESTAMP WHERE PB_CMP_CD=IN_COMPANY AND PB_RUN_CD=IN_PB_RUN_CD;
    ELSE
      UPDATE PBM_CTRL_DETAIL SET PB_RUN_NO=PB_RUN_NO+1, PB_RUN_DATE=CURRENT TIMESTAMP WHERE PB_CMP_CD=IN_COMPANY AND PB_RUN_CD=IN_PB_RUN_CD;
    END IF;
  END IF;

  IF CX_TYPE='' then
    SET OUT_NO = RTRIM((LTRIM(CHAR(NO_TEMP))));
  ELSE
  	IF XC_FULL(OUT_NO, 'Y')=0 THEN
  	  SET OUT_NO = GENERATE_STRING0(CHAR(NO_TEMP), XC_FULL(CX_TYPE, 'N'), '0');
  	ELSE
      SET OUT_NO = PB_RUN_YR_TEMP||GENERATE_STRING0(LTRIM(RTRIM(CHAR(NO_TEMP))), XC_FULL(CX_TYPE, 'N'), '0');
    END IF;
  END IF;
END

select * from FNT_RECEPT_HEAD


create table SDT_BILLTRAN
(
       ID bigint GENERATED ALWAYS AS IDENTITY(START WITH 1, INCREMENT BY 1, NO CACHE) primary key,
       pb_cmp_cd           varchar(20) default '' not null, --4+
       op_vt_date          date default null,
       op_asgn_date        date default null,
       op_vt_no            int default 0 not null,
       op_asgn_no          int default 0 not null,
       HN_LOCAL            varchar(20) default '' not null,
       HN                  varchar(20) default '' not null, --5+
       SessionId           varchar(20) default '' not null, --4+
       Authcode            varchar(20) default '' not null, --7
       DTTran              date    default null not null, --19
       HCode               varchar(20) default '' not null, --5
       Invno               varchar(20) default '' not null, --9+
       Billno              varchar(20) default '' not null, --9+
       MemberNo            varchar(255) default '' not null,--5+
       Amount              DOUBLE default 0       not null, --4+
       Paid                DOUBLE default 0       not null, --4+
       VerCode             varchar(255)default '' not null, --5+
       TFlag               varchar(20) default '' not null, --1
       Pid                 varchar(20) default '' not null, --13
       Name                varchar(255) default '' not null,--10+   PTNAME
       HMain               varchar(20) default '' not null, --5
       PayPlan             varchar(20) default '' not null, --2
       ClaimAmt            DOUBLE default 0 not null,       --4+
       OtherPayPlan        varchar(20) default '' not null, --2
       OtherPay            varchar(20) default '' not null, --4+
       PB_USER_CREATE VARCHAR (20) not null default '',
       PB_USER_LAST VARCHAR (20) not null default '',
       PB_USER_NOW VARCHAR (20) not null default '',
       pb_now timestamp default current timestamp
)

select * from syscat.functions where funcschema='DB2ADMIN';

select * from fnt_recept_detail

select * from opm_pt

select * from PBM_CMP;

select * from


--drop procedure p_insert_BILLTRAN;

create procedure p_insert_BILLTRAN(in ipb_cmp_cd varchar(20), in iop_hn varchar(20), in ifn_doc_no varchar(20), in ifn_doc_type varchar(20), in iSessionId varchar(20))
LANGUAGE SQL
begin atomic
     insert into SDT_BILLTRAN (pb_cmp_cd, hn, fn_doc_type,
         op_vt_date, op_vt_no, op_asgn_date, op_asgn_no,
         DTTran, Invno, Amount, TFlag, pid, Name,
         HMAIN, HCODE, PayPlan, ClaimAmt, OtherPayPlan, SessionId, HN_LOCAL)
         select a.PB_CMP_CD, a.OP_HN, a.FN_DOC_TYPE,
                a.OP_VT_DATE, a.OP_VT_NO, a.OP_ASGN_DATE, a.OP_ASGN_NO,
                a.FN_DOC_DATE, a.FN_DOC_NO, sum(f.fn_paid_amt), 'A',
                b.op_id_no, PTNAME(a.OP_HN),
                g.pb_nsho_id, g.pb_nsho_id, '80',
                sum(f.fn_paid_amt), '0', iSessionId, c.op_hn_local
       from FNT_RECEPT_HEAD a
       left join opm_pt b on (a.OP_HN=b.op_hn)
       left join opm_pt_local c on (a.PB_CMP_CD=c.pb_cmp_cd and a.OP_HN=c.op_hn)
       left join fnt_recept_detail f on (a.PB_CMP_CD=f.pb_cmp_cd and a.fn_doc_no=f.fn_doc_no and a.FN_DOC_TYPE=f.FN_DOC_TYPE)
       left join PBM_CMP g on (a.PB_CMP_CD=g.pb_cmp_cd)
       where a.pb_cmp_cd=ipb_cmp_cd and a.op_hn=iop_hn and a.fn_doc_no=ifn_doc_no and a.fn_doc_type=ifn_doc_type
       group by a.PB_CMP_CD, a.FN_DOC_DATE, a.FN_DOC_NO, a.FN_DOC_TYPE, a.OP_HN,
                a.OP_VT_DATE, a.OP_VT_NO, a.OP_ASGN_DATE, a.OP_ASGN_NO,
                a.FN_DOC_DATE, a.FN_DOC_NO, b.op_id_no, g.pb_nsho_id, c.op_hn_local;
                
       insert into SDT_BILLTRAN (pb_cmp_cd, hn, fn_doc_type,
         op_vt_date, op_vt_no, op_asgn_date, op_asgn_no,
         DTTran, Invno, Amount, TFlag, pid, Name,
         HMAIN, HCODE, PayPlan, ClaimAmt, OtherPayPlan, SessionId, HN_LOCAL)
         select a.PB_CMP_CD, a.OP_HN, a.FN_DOC_TYPE,
                a.OP_VT_DATE, a.OP_VT_NO, a.OP_ASGN_DATE, a.OP_ASGN_NO,
                a.FN_DOC_DATE, a.FN_DOC_NO, sum(f.fn_paid_amt), 'A',
                b.op_id_no, PTNAME(a.OP_HN),
                g.pb_nsho_id, g.pb_nsho_id, '80',
                sum(f.fn_paid_amt), '0', iSessionId, c.op_hn_local
       from FNT_RECEPT_HEAD a
       left join opm_pt b on (a.OP_HN=b.op_hn)
       left join opm_pt_local c on (a.PB_CMP_CD=c.pb_cmp_cd and a.OP_HN=c.op_hn)
       left join fnt_recept_detail f on (a.PB_CMP_CD=f.pb_cmp_cd and a.fn_doc_no=f.fn_doc_no and a.FN_DOC_TYPE=f.FN_DOC_TYPE)
       left join PBM_CMP g on (a.PB_CMP_CD=g.pb_cmp_cd)
       where a.pb_cmp_cd=ipb_cmp_cd and a.op_hn=iop_hn and a.fn_doc_no=ifn_doc_no and a.fn_doc_type=ifn_doc_type
       group by a.PB_CMP_CD, a.FN_DOC_DATE, a.FN_DOC_NO, a.FN_DOC_TYPE, a.OP_HN,
                a.OP_VT_DATE, a.OP_VT_NO, a.OP_ASGN_DATE, a.OP_ASGN_NO,
                a.FN_DOC_DATE, a.FN_DOC_NO, b.op_id_no, g.pb_nsho_id, c.op_hn_local;
end

p_insert_BILLTRAN

call p_insert_BILLTRAN('1', '2016136883', '2017212584', '003', '1');

select * from opm_pt

select * from SDT_BILLTRAN;

select * from PBM_CMP;

     insert into SDT_BILLTRAN (pb_cmp_cd, hn, fn_doc_type,
         op_vt_date, op_vt_no, op_asgn_date, op_asgn_no,
         DTTran, Invno, Amount, TFlag, pid, Name,
         HMAIN, HCODE, PayPlan, ClaimAmt, OtherPayPlan, SessionId, HN_LOCAL)
         select a.PB_CMP_CD, a.OP_HN, a.FN_DOC_TYPE,
                a.OP_VT_DATE, a.OP_VT_NO, a.OP_ASGN_DATE, a.OP_ASGN_NO,
                a.FN_DOC_DATE, a.FN_DOC_NO, sum(f.fn_paid_amt), 'A',
                b.op_id_no, PTNAME(a.OP_HN),
                g.pb_nsho_id, g.pb_nsho_id, '80',
                sum(f.fn_paid_amt), '0', '2',
       from FNT_RECEPT_HEAD a
       left join opm_pt b on (a.OP_HN=b.op_hn)
       left join opm_pt_local c on (a.PB_CMP_CD=c.pb_cmp_cd and a.OP_HN=c.op_hn)
       left join fnt_recept_detail f on (a.PB_CMP_CD=f.pb_cmp_cd and a.fn_doc_no=f.fn_doc_no and a.FN_DOC_TYPE=f.FN_DOC_TYPE)
       left join PBM_CMP g on (a.PB_CMP_CD=g.pb_cmp_cd)
       where a.pb_cmp_cd='1' and a.op_hn='2016136883' and a.fn_doc_no='2017212584' and a.fn_doc_type='003'
       group by a.PB_CMP_CD, a.FN_DOC_DATE, a.FN_DOC_NO, a.FN_DOC_TYPE, a.OP_HN,
                a.OP_VT_DATE, a.OP_VT_NO, a.OP_ASGN_DATE, a.OP_ASGN_NO,
                a.FN_DOC_DATE, a.FN_DOC_NO, b.op_id_no, g.pb_nsho_id;

   insert into SDT_BILLTRAN (pb_cmp_cd, hn,
         op_vt_date, op_vt_no, op_asgn_date, op_asgn_no,
         DTTran, Invno, Amount, TFlag, pid, Name,
         HMAIN, HCODE, PayPlan, ClaimAmt, OtherPayPlan, SessionId)
         
         select a.PB_CMP_CD, a.OP_HN,
                a.OP_VT_DATE, a.OP_VT_NO, a.OP_ASGN_DATE, a.OP_ASGN_NO,
                a.FN_DOC_DATE, a.FN_DOC_NO, sum(f.fn_paid_amt), 'A',
                b.op_id_no, PTNAME(a.OP_HN),
                g.pb_nsho_id, g.pb_nsho_id, '80',
                sum(f.fn_paid_amt), '0', '1'
       from FNT_RECEPT_HEAD a
       left join opm_pt b on (a.OP_HN=b.op_hn)
       left join opm_pt_local c on (a.PB_CMP_CD=c.pb_cmp_cd and a.OP_HN=c.op_hn)
       left join fnt_recept_detail f on (a.PB_CMP_CD=f.pb_cmp_cd and a.fn_doc_no=f.fn_doc_no and a.FN_DOC_TYPE=f.FN_DOC_TYPE)
       left join PBM_CMP g on (a.PB_CMP_CD=g.pb_cmp_cd)
       where a.pb_cmp_cd='1' and a.op_hn='2016136883' and a.fn_doc_no='2017212584' and a.fn_doc_type='003'
       group by a.PB_CMP_CD, a.FN_DOC_DATE, a.FN_DOC_NO, a.FN_DOC_TYPE, a.OP_HN,
                a.OP_VT_DATE, a.OP_VT_NO, a.OP_ASGN_DATE, a.OP_ASGN_NO,
                a.FN_DOC_DATE, a.FN_DOC_NO, b.op_id_no, g.pb_nsho_id--, 'A', '80', 0.00, 1

       ;
       
select * from SDT_BILLTRAN;
       
select * from FNT_RECEPT_HEAD where pb_cmp_cd='1' and fn_doc_date='2017-10-01' and fn_doc_type='003';


select * from syscat.functions where funcname='F_CHAD_ITEM_NHSO61';

create function f_chad_item_nhso61(ipb_cm_cd varchar(20), imodule varchar(20), ireq_type varchar(20), ireq_no varchar(20), ireq varchar(20))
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
    set req = ireq;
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
    set req = ireq;
  end if;
  return req;
end

--drop function f_bill_item_61;

create function f_bill_item_61(ipb_cm_cd varchar(20), imodule varchar(20), ireq_type varchar(20), ireq_no varchar(20), ireq varchar(20), ifn_cd varchar(20))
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
    set req = (select a.ph_ptucode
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

select * from XRM_CODE;
select * from LBM_CODE;
select * from DTM_CODE;
select * from SVM_CODE;
select * from KYM_CODE;
select * from PYM_CODE;

--drop function f_bill_item_des61;

select * from PHM_DRUG;

create function f_bill_item_des61(ipb_cm_cd varchar(20), imodule varchar(20), ireq_type varchar(20), ireq_no varchar(20), ireq varchar(20), ifn_cd varchar(20))
returns varchar(255)
LANGUAGE SQL
BEGIN ATOMIC
  declare req varchar(255) default '';
--  if (imodule='PHAR') then
--    set req = ireq;
  --if (imodule='XRAY') then
  if (ireq_type='XRAY' or imodule='XRAY') then
    set req = (select b.xr_des
           from XRT_DETAIL a
           left join XRM_CODE b on (a.XR_CD=b.XR_cd and a.XR_GRP=b.xr_grp)
           where a.XR_REQ_NO=ireq_no and a.xr_cd=ireq and a.pb_cmp_cd=ipb_cm_cd fetch first 1 rows only);
  elseif (ireq_type='LAB') then
    set req = (select b.lb_des
           from LBT_DETAIL a
           left join LBM_CODE b on (a.LB_CD=b.LB_cd and a.LB_GRP=b.lb_grp)
           where a.LB_REQ_NO=ireq_no and a.lb_cd=ireq and a.pb_cmp_cd=ipb_cm_cd fetch first 1 rows only);
  elseif (imodule='PHAR') then
    --set req = ireq;
    --set req = (select b.ph_ptucode
--      from PHT_ODREQ a
--      left join PHM_DRUG b on (b.ph_drug_cd=a.ph_drug_cd)
--      where a.ph_doc_no=ireq_no and a.pb_cmp_cd=ipb_cm_cd fetch first 1 rows only);
    set req = (select a.ph_tradname
           from PHM_DRUG a
           where a.ph_drug_cd=ireq);
  elseif (imodule='DENTAL') then
    set req = (select b.dt_des
           from DTT_DETAIL a
           left join DTM_CODE b on (a.DT_CD=b.DT_cd and a.DT_GRP=b.DT_grp)
           where a.DT_REQ_NO=ireq_no and a.DT_cd=ireq and a.pb_cmp_cd=ipb_cm_cd fetch first 1 rows only);
  elseif (imodule='OTHER' or ireq_type='SERVICE') then
    set req = (select b.sv_des
           from SVT_DETAIL a
           left join SVM_CODE b on (a.SV_CD=b.sv_cd and a.sv_GRP_cd=b.sv_grp_cd)
           where a.SV_REQ_NO=ireq_no and a.sv_cd=ireq and a.pb_cmp_cd=ipb_cm_cd fetch first 1 rows only);
  elseif (imodule='Hemo') then
    set req = (select b.ky_des
           from KYT_DETAIL a
           left join KYM_CODE b on (a.KY_CD=b.KY_cd and a.KY_GRP=b.KY_grp)
           where a.KY_REQ_NO=ireq_no and a.KY_cd=ireq and a.pb_cmp_cd=ipb_cm_cd fetch first 1 rows only);
  elseif (ireq_type='PHYSICAL') then
    set req = (select b.py_des
           from PYT_DETAIL a
           left join PYM_CODE b on (a.pY_CD=b.pY_cd and a.pY_GRP=b.pY_grp)
           where a.PY_REQ_NO=ireq_no and a.PY_cd=ireq and a.pb_cmp_cd=ipb_cm_cd fetch first 1 rows only);
  end if;
  
  if (req='' or req is null) then
    --set req = ireq;
    set req = (select DESC from fnm_code_xml where fn_Type='S' and FN_CODE=ifn_cd);
  end if;
  
  if (req='' or req is null) then
    set req = ireq;
  end if;
  return req;
end


select * from


select * from XRM_PRI


select a.PB_CMP_CD, a.OP_HN, a.FN_DOC_NO, a.FN_DOC_TYPE as,
a.FN_DOC_DATE, a.
from FNT_RECEPT_HEAD a
left join fnt_recept_detail f on (a.PB_CMP_CD=f.pb_cmp_cd and a.fn_doc_no=f.fn_doc_no and a.FN_DOC_TYPE=f.FN_DOC_TYPE)
where a.pb_cmp_cd=ipb_cmp_cd and a.op_hn=iop_hn and a.fn_doc_no=ifn_doc_no and a.fn_doc_type=ifn_doc_type
group by a.PB_CMP_CD, a.FN_DOC_DATE, a.FN_DOC_NO, a.FN_DOC_TYPE, a.OP_HN,
        a.OP_VT_DATE, a.OP_VT_NO, a.OP_ASGN_DATE, a.OP_ASGN_NO,
        a.FN_DOC_DATE, a.FN_DOC_NO, b.op_id_no, g.pb_nsho_id, c.op_hn_local;
        
select * from FNT_OP_KEEP

select * from syscat.functions where funcname='F_CHANGE_CITEM';

select fn_paid_amt, fn_disc_amt,
fn_expssdata_cd from CHA_expssdata where
pb_cmp_cd='1'
and fn_doc_type=''
and fn_doc_no='003'

select * from syscat.views where viewname='CHA_EXPSSDATA';

CREATE view CHA_expssdata
    (
        pb_cmp_cd,
        fn_doc_type,
        fn_paid_amt,
        fn_disc_amt,
        fn_doc_date,
        fn_doc_no,
        fn_expssdata_cd
    ) AS
SELECT
    rd.pb_cmp_cd,
    rd.fn_doc_type,
    sum(rd.fn_paid_amt) AS fn_paid_amt,
    sum(rd.fn_disc_amt) AS fn_disc_amt,
    rd.fn_doc_date,
    rd.fn_doc_no,
    fc.fn_expssdata_cd
FROM fnt_recept_detail rd
LEFT JOIN
    fnm_code fc ON (fc.fn_cd=rd.fn_cd)
WHERE fc.fn_expssdata_cd<>''
GROUP BY rd.pb_cmp_cd,
    rd.fn_doc_type,
    rd.fn_doc_date,
    rd.fn_doc_no,
    fc.fn_expssdata_cd
    
select * from fnm_code;
        
select * from FNT_OP_KEEP where pb_cmp_cd='1' and op_vt_date='2017-10-01';
        
select * from FNT_RECEPT_HEAD where pb_cmp_cd='1' and fn_doc_no='2017000100' and fn_doc_type='003';
        
        
(select b.ph_ptucode
      from PHT_ODREQ a
      left join PHM_DRUG b on (b.ph_drug_cd=a.ph_drug_cd)
      where a.ph_doc_no=ireq_no and a.pb_cmp_cd=ipb_cm_cd fetch first 1 rows only)
        
select * from FNT_RECEPT_DETAIL_opd;

create table fnm_code_xml
(
       ID bigint GENERATED ALWAYS AS IDENTITY(START WITH 1, INCREMENT BY 1, NO CACHE) primary key,
       fn_Type   varchar(20) default '' not null,
       FN_CODE   varchar(20) default '' not null,
       LCCODE    varchar(20) default '' not null,
       STDCODE    varchar(20) default '' not null,
       DESC      varchar(255) default '' not null,
       PB_USER_CREATE VARCHAR (20) not null default '',
       PB_USER_LAST VARCHAR (20) not null default '',
       PB_USER_NOW VARCHAR (20) not null default '',
       pb_now timestamp default current timestamp
)

create unique index fk_fnm_code_xml on fnm_code_xml(fn_Type, FN_CODE, LCCODE, STDCODE);

insert into fnm_code_xml(fn_Type, FN_CODE, LCCODE, STDCODE, DESC)values('S', '111200', 'BX2000', 'BX00001', 'xxxxxxxxxx');

select * from FNT_OP_KEEP where pb_cmp_cd='1' and op_vt_date='2017-10-10';
        
select * from FNT_RECEPT_DETAIL_opd where pb_cmp_cd='1' and op_vt_date='2017-01-01';


--drop view V_ITEMS_SSDATA;
        
CREATE view V_ITEMS_SSDATA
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
    (case f.fn_cd when '110103' then f.pb_req_no else '' end) as SvRefId,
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
    
select * from V_ITEMS_SSDATA1 where pb_cmp_cd='1' and InvNo='2017000100' and FN_DOC_TYPE='003';
select * from V_ITEMS_SSDATA2 where pb_cmp_cd='1' and InvNo='2017000100' and FN_DOC_TYPE='003';

select PB_CMP_CD, FN_DOC_TYPE, OP_HN, OP_VT_DATE, OP_VT_NO, OP_ASGN_DATE, OP_ASGN_NO, INVNO,
         SVDATE, BILLMUAD, LCCODE, STDCODE, DESC, QTY, UP, CHARGEAMT, CLAIMUP, CHARGEAMOUNT, SVREFID, CLAIMCAT
         from V_ITEMS_SSDATA1 where pb_cmp_cd='1' and InvNo='2017000100' and FN_DOC_TYPE='003';


select * from fnt_op_keep where pb_cmp_cd='1' and op_vt_date='2017-01-01' and pb_req_type='RETOPD';

select * from op_vt_date 2009003402

CREATE view V_ITEMS_SSDATA1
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
    SVREFID,
    CLAIMCAT
FROM V_ITEMS_SSDATA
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
    SVREFID,
    CLAIMCAT




select * from FNM_SSDXML

select * from fnm_code

--alter table fnm_code add fn_expssdataxml_cd varchar(20) default '' not null;

select case fn_expssdata_cd
       when '10' then 'A'
       when '11' then 'B'
       when '12' then 'C'
       when '13' then 'D'
       when '14' then 'E'
       when '15' then 'F'
       when '16' then 'G'
       when '17' then 'H'
       when '18' then 'I'
       else fn_expssdata_cd end as fn_expssdata_cd
        from fnm_code where fn_expssdata_cd<>'';
        
update fnm_code set fn_expssdataxml_cd= (case fn_expssdata_cd
       when '10' then 'A'
       when '11' then 'B'
       when '12' then 'C'
       when '13' then 'D'
       when '14' then 'E'
       when '15' then 'F'
       when '16' then 'G'
       when '17' then 'H'
       when '18' then 'I'
       else fn_expssdata_cd end) where fn_expssdata_cd<>'';
       
select * from PHT_ODREQ where ph_drug_cd='PIRI-01';

                                                                
select * from PHT_ODREQ where pb_cmp_cd='1' and ph_doc_type='PAYOPD' and ph_doc_no='160/000079' and ph_drug_cd='PIRI-01';

PIRI-01

SELECT
    a.pb_cmp_cd,
    a.ky_req_no,
    a.ky_req_date,
    b.pb_dep_des
FROM kyt_head a
LEFT JOIN
    pbm_depart b ON(b.pb_dep_cd=a.pb_dep_cd
    AND b.pb_dep_cmp_cd=a.pb_cmp_cd)
WHERE a.pb_cmp_cd='1'
    AND a.op_hn='2006031907'
    AND a.ip_an='2018000013'
    AND a.op_vt_no=343
    AND a.op_vt_date='2018-01-01 00:00:00'
    AND a.op_asgn_no=438
    AND a.op_asgn_date='2018-01-01 00:00:00'
    AND
    (
        (
            a.pb_rec_cd is null
        )
        OR
        (
            a.pb_rec_cd<>'CANCEL'
        )
    )
    
    
SELECT
    a.ky_cd,
    b.ky_des,
    a.fn_cd,
    a.ky_cd,
    c.fn_desthi,
    a.ky_qty AS qty,
    CASE
        WHEN coalesce(a.pb_rec_cd, '')='CANCEL'
        THEN -a.Ky_pri
        ELSE a.Ky_pri
    END AS pri,
    CASE
        WHEN coalesce(a.pb_rec_cd, '')='CANCEL'
        THEN -(a.Ky_qty*a.ky_pri)
        ELSE (a.Ky_qty*a.ky_pri)
    END AS sumpri
FROM kyt_detail a
LEFT JOIN
    kym_code b ON(b.ky_cd=a.ky_cd
    AND a.ky_grp=b.ky_grp)
LEFT JOIN
    fnm_code c ON(c.fn_cd=a.fn_cd)
WHERE a.pb_cmp_cd='1'
    AND a.ky_req_no='2018000120'
    AND (a.pb_rec_cd<>'CANCEL' or a.pb_rec_cd is null)
    
2018000120
2018000298
2018000493

select * from EMM_EMPLOYEE where em_name='สเกน';

select * from kyt_detail where pb_cmp_cd='1' and


select a.PB_CMP_CD, a.OP_HN, a.FN_DOC_TYPE,
                a.OP_VT_DATE, a.OP_VT_NO, a.OP_ASGN_DATE, a.OP_ASGN_NO,
                a.FN_DOC_DATE, a.FN_DOC_NO, sum(f.fn_paid_amt), 'A',
                b.op_id_no, PTNAME(a.OP_HN),
                g.pb_nsho_id, g.pb_nsho_id, '80',
                sum(f.fn_paid_amt), '0', c.op_hn_local
       from FNT_RECEPT_HEAD a
       left join opm_pt b on (a.OP_HN=b.op_hn)
       left join opm_pt_local c on (a.PB_CMP_CD=c.pb_cmp_cd and a.OP_HN=c.op_hn)
       left join fnt_recept_detail f on (a.PB_CMP_CD=f.pb_cmp_cd and a.fn_doc_no=f.fn_doc_no and a.FN_DOC_TYPE=f.FN_DOC_TYPE)
       left join PBM_CMP g on (a.PB_CMP_CD=g.pb_cmp_cd)
       where a.pb_cmp_cd='1' and a.fn_doc_no='2017000100' and a.fn_doc_type='003'
       group by a.PB_CMP_CD, a.FN_DOC_DATE, a.FN_DOC_NO, a.FN_DOC_TYPE, a.OP_HN,
                a.OP_VT_DATE, a.OP_VT_NO, a.OP_ASGN_DATE, a.OP_ASGN_NO,
                a.FN_DOC_DATE, a.FN_DOC_NO, b.op_id_no, g.pb_nsho_id, c.op_hn_local;

select * from FNT_OP_KEEP where pb_cmp_cd='1' and op_vt_date='2017-01-01';

--drop view v_bill_disp;

create view v_bill_disp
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
    h.op_id_no,
    f.pb_req_no,
    (b.fn_pay/(f.fn_amt/(case f.pb_req_qty when 0 then 1 else f.pb_req_qty end))) qty,
    b.fn_pay as ChargeAmount,
    (case f.fn_cd when '110103' then f.pb_req_no else '' end) as SvRefId,
    f.pb_now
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
    
drop view v_bill_disp_1;
    
create view v_bill_disp_1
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
    h.op_id_no,
    f.pb_req_no,
    s.op_hn_local,
    (b.fn_pay/(f.fn_amt/(case f.pb_req_qty when 0 then 1 else f.pb_req_qty end))) qty,
    b.fn_pay as ChargeAmount,
    (case f.fn_cd when '110103' then f.pb_req_no else '' end) as SvRefId,
    f.pb_now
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


select pb_req_no, op_hn_local, sum(qty) as qty, sum(chargeamount) as chargeamount from v_bill_disp_1 where svrefid<>'' and
    PB_CMP_CD='1'
    and InvNo='2017000100'
    and FN_DOC_TYPE='003'
group by pb_req_no, op_hn_local

drop function f_prescdt;

create function f_prescdt(ipb_cm_cd varchar(20), iph_doc_no varchar(20))
returns timestamp
begin atomic
   return (select timestamp(ph_doc_date, ph_doc_time) from PHT_OHREQ where pb_cmp_cd=ipb_cm_cd and ph_doc_type='PAYOPD' and ph_doc_no=iph_doc_no);
end

create function f_dispdt(ipb_cm_cd varchar(20), iph_doc_no varchar(20))
returns timestamp
begin atomic
   return (select pay_now from PHT_OHREQ where pb_cmp_cd=ipb_cm_cd and ph_doc_type='PAYOPD' and ph_doc_no=iph_doc_no);
end

select * from PHT_OHREQ;
    
    
group by pb_req_no
    
select * from PBM_CMP;

select * from OPM_PT;

CREATE procedure p_dispensing
    (
        in ipb_cmp_cd varchar(20),
        in ifn_doc_no varchar(20),
        in ifn_doc_type varchar(20),
        in iSessionId varchar(20)
    )
    LANGUAGE SQL
begin atomic
    declare lnhso varchar(20) default '';
    declare op_hn varchar(20) default '';
    declare op_vt_date, op_asgn_date date;
    declare op_vt_no, op_asgn_no int;
    set lnhso = (select pb_nsho_id from pbm_cmp where pb_cmp_cd=ipb_cmp_cd);
    FOR row AS
    (
    SELECT
        pb_req_no,
        sum(qty) AS qty,
        sum(chargeamount) AS chargeamount,
        op_hn_local
    FROM v_bill_disp
    WHERE svrefid<>''
        AND PB_CMP_CD=ipb_cmp_cd
        AND InvNo=ifn_doc_no
        AND FN_DOC_TYPE=ifn_doc_type
    GROUP BY pb_req_no, op_hn_local
    )
    DO
      select * from v_bill_disp2 a where a.PB_CMP_CD='1'
             and a.InvNo='2017000100'
             and a.FN_DOC_TYPE='003'
    END FOR;
END
    
select * from PBM_CMP
    
select * from PHT_ODREQ
    
select * from syscat.procedures where procschema='DB2ADMIN';

select * from syscat.functions where funcschema='DB2ADMIN' and funcname like '%GETD%';
    
select timestamp(ph_doc_date, ph_doc_time) from PHT_OHREQ where pb_cmp_cd='1' and ph_doc_type='PAYOPD' and ph_doc_no='149/224631';

select pay_now from PHT_OHREQ where pb_cmp_cd='1' and ph_doc_type='PAYOPD' and ph_doc_no='149/224631';

select * from OPT_ASSIGN

select * from EMM_EMPLOYEE where em_cmp_cd='1' and em_cd='550511';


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
    
select * from v_bill_disp1 where pb_cmp_cd='1' and FN_DOC_TYPE='003' and InvNo='2017000100';
    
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



select * from v_bill_disp2 a where a.PB_CMP_CD='1'
    and a.InvNo='2017000100'
    and a.FN_DOC_TYPE='003'

select * from opm_pt;

select * from pbm_cmp;
    
create function GET_DOCOFCASH(company varchar(20), visitdate date, visitno integer) returns varchar(100)
 language sql
 NO EXTERNAL ACTION
begin atomic
  DECLARE docno varchar(100);
  set docno = '';
  FOR row AS (
    select fn_doc_no
    from fnt_recept_head
    where pb_cmp_cd = company
    and op_vt_date = visitdate
    and op_vt_no = visitno
    and fn_doc_type = '001'
    and fn_doc_sts <> 'CANCEL')
  DO
    if (docno <> '') then
      SET docno = rtrim(docno) || ',';
    end if;
    SET docno = rtrim(docno) || row.fn_doc_no;
  END FOR;
  return docno;
end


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
    and a.PB_CMP_CD='1'
    and a.FN_DOC_TYPE='003'
    and a.FN_DOC_NO='2017000100'
    
    and svrefid<>'';



insert into fnm_code_xml(fn_type, fn_code, lccode, stdcode, desc, pb_user_create )values('S', '111300', '111300', '111300', 'ค่าบริการของผู้ประกอบโรคศิลปะอื่นๆ', 'I');
insert into fnm_code_xml(fn_type, fn_code, lccode, stdcode, desc, pb_user_create )values('S', '120102', '120102', '120102', 'ค่าตรวจรักษากรณีผู้ป่วยนอก ครั้งต่อไป สำหรับปัญหาเดียวกัน', 'I');
insert into fnm_code_xml(fn_type, fn_code, lccode, stdcode, desc, pb_user_create )values('S', '120304', '120304', '120304', 'ค่าผู้ประกอบโรคศิลปะ', 'I');
insert into fnm_code_xml(fn_type, fn_code, lccode, stdcode, desc, pb_user_create )values('S', '110602', '110602', '110602', 'ค่าแพทย์นิติเวช', 'I');
insert into fnm_code_xml(fn_type, fn_code, lccode, stdcode, desc, pb_user_create )values('S', '120101', '120101', '120101', 'ค่าตรวจรักษากรณีผู้ป่วยนอกครั้งแรก', 'I');
insert into fnm_code_xml(fn_type, fn_code, lccode, stdcode, desc, pb_user_create )values('S', '120104', '120104', '120104', 'ค่าตรวจรักษากรณีผู้ป่วยนอกฉุกเฉิน', 'I');
insert into fnm_code_xml(fn_type, fn_code, lccode, stdcode, desc, pb_user_create )values('S', '120105', '120105', '120105', 'ค่าตรวจรักษากรณีผู้ป่วยใน ครั้งแรก สำหรับการตรวจรับตัวครั้งนั้น', 'I');
insert into fnm_code_xml(fn_type, fn_code, lccode, stdcode, desc, pb_user_create )values('S', '120106', '120106', '120106', 'ค่าตรวจรักษากรณีผู้ป่วยใน ครั้งต่อไป สำหรับการรับตรวจครั้งนั้น', 'I');
insert into fnm_code_xml(fn_type, fn_code, lccode, stdcode, desc, pb_user_create )values('S', '120107', '120107', '120107', 'ค่าตรวจรักษากรณีผู้ป่วยใน เมื่อจำหน่ายผู้ป่วยและสรุปเวชระเบียน', 'I');
insert into fnm_code_xml(fn_type, fn_code, lccode, stdcode, desc, pb_user_create )values('S', '120111', '120111', '120111', 'ค่าตรวจวินิจฉัยสาขาเฉพาะ/ ค่าแพทย์ที่ปรึกษา', 'I');
insert into fnm_code_xml(fn_type, fn_code, lccode, stdcode, desc, pb_user_create )values('S', '120200', '120200', '120200', 'ค่าทำศัลยกรรมและหัตถการต่างๆ ของผู้ประกอบวิชาชีพ', 'I');
insert into fnm_code_xml(fn_type, fn_code, lccode, stdcode, desc, pb_user_create )values('S', '111209', '111209', '111209', 'ค่าบริการผู้ประกอบวิชาชีพแพทย์', 'I');
insert into fnm_code_xml(fn_type, fn_code, lccode, stdcode, desc, pb_user_create )values('S', '120103', '120103', '120103', 'ค่าตรวจรักษากรณีผู้ป่วยนอก ครั้งต่อไป สำหรับปํญหาเรื้อรัง', 'I');
insert into fnm_code_xml(fn_type, fn_code, lccode, stdcode, desc, pb_user_create )values('S', '120109', '120109', '120109', 'ค่าตรวจรักษากรณีผู้ป่วยใน ครั้งต่อไป สำหรับการรับตัวในห้องผู้ป่วยหนัก', 'I');
insert into fnm_code_xml(fn_type, fn_code, lccode, stdcode, desc, pb_user_create )values('S', '120110', '120110', '120110', 'ค่าตรวจรักษากรณีผู้ป่วยในประจำวัน', 'I');
insert into fnm_code_xml(fn_type, fn_code, lccode, stdcode, desc, pb_user_create )values('S', '120108', '120108', '120108', 'ค่าตรวจรักษากรณีผู้ป่วยใน ครั้งแรก สำหรับการรับตัวในห้องผู้ป่วยหนัก', 'I');
insert into fnm_code_xml(fn_type, fn_code, lccode, stdcode, desc, pb_user_create )values('S', '120136', '120136', '120136', 'ค่าแพทย์เซ็นต์ใบรับรองแพทย์ คร.5', 'I');
insert into fnm_code_xml(fn_type, fn_code, lccode, stdcode, desc, pb_user_create )values('S', '120201', '120201', '120201', 'ค่าธรรมเนียมแพทย์ผ่าตัด-การผ่าตัดถุงน้ำดีแบบผ่านกล้อง', 'I');


1
insert into fnm_code_xml(fn_type, fn_code, lccode, stdcode, desc, pb_user_create )values('S', '120112', '120112', '120112', 'ค่าตรวจสุขภาพต่างๆ', 'G');
insert into fnm_code_xml(fn_type, fn_code, lccode, stdcode, desc, pb_user_create )values('S', '260002', '260002', '260002', 'ค่าจอดรถ', 'G');
insert into fnm_code_xml(fn_type, fn_code, lccode, stdcode, desc, pb_user_create )values('S', '800014', '800014', '800014', 'ค่าบริจาคงานกอล์ฟการกุศลบริจาคเข้าโครงการ เพื่อ...หมาของพ่อ', 'G');
insert into fnm_code_xml(fn_type, fn_code, lccode, stdcode, desc, pb_user_create )values('S', '260013', '260013', '260013', 'ค่าเช่าสถานที่', 'G');
insert into fnm_code_xml(fn_type, fn_code, lccode, stdcode, desc, pb_user_create )values('S', '260014', '260014', '260014', 'วัดสายตาและทำแว่นสายตา', 'G');
insert into fnm_code_xml(fn_type, fn_code, lccode, stdcode, desc, pb_user_create )values('S', '260005', '260005', '260005', 'ค่าไฟฟ้า', 'G');
insert into fnm_code_xml(fn_type, fn_code, lccode, stdcode, desc, pb_user_create )values('S', '260051', '260051', '260051', 'ค่าเช่ารถหน่วยปฐมพยาบาลฉุกเฉิน', 'G');
insert into fnm_code_xml(fn_type, fn_code, lccode, stdcode, desc, pb_user_create )values('S', '260003', '260003', '260003', 'ค่าบริการสถานที่', 'G');
insert into fnm_code_xml(fn_type, fn_code, lccode, stdcode, desc, pb_user_create )values('S', '260016', '260016', '260016', 'ค่าทางจิตวิทยา', 'G');
insert into fnm_code_xml(fn_type, fn_code, lccode, stdcode, desc, pb_user_create )values('S', '111400', '111400', '111400', 'ค่าบริการเหมาจ่ายการรักษาพยาบาล', 'G');
insert into fnm_code_xml(fn_type, fn_code, lccode, stdcode, desc, pb_user_create )values('S', '111402', '111402', '111402', 'ค่าบริการโรงพยาบาลกรณีผู้ป่วยนอกต่อวันต่อครั้ง', 'G');
insert into fnm_code_xml(fn_type, fn_code, lccode, stdcode, desc, pb_user_create )values('S', '111407', '111407', '111407', 'ค่าบริการทางการแพทย์อื่นๆ (ค่าบริการโรงพยาบาล กรณีผู้ป่วยใน ต่อวัน)', 'G');
insert into fnm_code_xml(fn_type, fn_code, lccode, stdcode, desc, pb_user_create )values('S', '111409', '111409', '111409', 'ค่าบริการโรงพยาบาล กรณีผู้ป่วยใน ต่อวัน ต่อครั้ง', 'G');
insert into fnm_code_xml(fn_type, fn_code, lccode, stdcode, desc, pb_user_create )values('S', '260104', '260104', '260104', 'ที่นอนไฟฟ้า', 'G');
insert into fnm_code_xml(fn_type, fn_code, lccode, stdcode, desc, pb_user_create )values('S', '240000', '240000', '240000', 'ค่าบริการและเก็บรักษาศพ', 'G');
insert into fnm_code_xml(fn_type, fn_code, lccode, stdcode, desc, pb_user_create )values('S', '260001', '260001', '260001', 'ค่าบริการพิเศษ', 'G');
insert into fnm_code_xml(fn_type, fn_code, lccode, stdcode, desc, pb_user_create )values('S', '260105', '260105', '260105', 'ค่าบริการพิเศษ(พยาบาลดูแล )', 'G');
insert into fnm_code_xml(fn_type, fn_code, lccode, stdcode, desc, pb_user_create )values('S', '260102', '260102', '260102', 'ค่าเบ็ดเตล็ด', 'G');
insert into fnm_code_xml(fn_type, fn_code, lccode, stdcode, desc, pb_user_create )values('S', '260106', '260106', '260106', 'ค่าบริการรถแท๊กซี่', 'G');
insert into fnm_code_xml(fn_type, fn_code, lccode, stdcode, desc, pb_user_create )values('S', '260107', '260107', '260107', 'ค่าบริการโรงพยาบาล', 'G');
insert into fnm_code_xml(fn_type, fn_code, lccode, stdcode, desc, pb_user_create )values('S', '160101', '160101', '160101', 'ค่าบริการชุดเหมาจ่าย', 'G');
insert into fnm_code_xml(fn_type, fn_code, lccode, stdcode, desc, pb_user_create )values('S', '260034', '260034', '260034', 'ค่าบริการฝากครรภ์ ครั้งต่อไป', 'G');
insert into fnm_code_xml(fn_type, fn_code, lccode, stdcode, desc, pb_user_create )values('S', '800008', '800008', '800008', 'ค่าสมัครเดิน-วี่งการกุศล', 'G');
insert into fnm_code_xml(fn_type, fn_code, lccode, stdcode, desc, pb_user_create )values('S', '800013', '800013', '800013', 'ค่าสนับสนุนเงินเพื่องานปีใหม่', 'G');
insert into fnm_code_xml(fn_type, fn_code, lccode, stdcode, desc, pb_user_create )values('S', '260049', '260049', '260049', 'ค่าSET ADMIT', 'G');
insert into fnm_code_xml(fn_type, fn_code, lccode, stdcode, desc, pb_user_create )values('S', '260004', '260004', '260004', 'ค่าน้ำประปา', 'G');
insert into fnm_code_xml(fn_type, fn_code, lccode, stdcode, desc, pb_user_create )values('S', '110607', '110607', '110607', 'ค่าปลอดเชื้อ', 'G');
insert into fnm_code_xml(fn_type, fn_code, lccode, stdcode, desc, pb_user_create )values('S', '111500', '111500', '111500', 'ค่าฉีดวัคซีนไข้หวัดใหญ่', 'G');
insert into fnm_code_xml(fn_type, fn_code, lccode, stdcode, desc, pb_user_create )values('S', '260015', '260015', '260015', 'ค่าบริการพิเศษ', 'G');
insert into fnm_code_xml(fn_type, fn_code, lccode, stdcode, desc, pb_user_create )values('S', '250000', '250000', '250000', 'ค่าบริการรถพยาบาล', 'G');
insert into fnm_code_xml(fn_type, fn_code, lccode, stdcode, desc, pb_user_create )values('S', '160102', '160102', '160102', 'ค่าบริการพยาบาลนอกสถานที่', 'G');
insert into fnm_code_xml(fn_type, fn_code, lccode, stdcode, desc, pb_user_create )values('S', '260050', '260050', '260050', 'ค่าผ้าอนามัย', 'G');
insert into fnm_code_xml(fn_type, fn_code, lccode, stdcode, desc, pb_user_create )values('S', '260101', '260101', '260101', 'ค่าบริการอื่นๆ', 'G');
insert into fnm_code_xml(fn_type, fn_code, lccode, stdcode, desc, pb_user_create )values('S', '111411', '111411', '111411', 'ค่าบริการทางการแพทย์อื่นๆ( ค่าถ่ายรูปเพื่อประเมินผลการรักษาต่อภาพ)', 'G');
insert into fnm_code_xml(fn_type, fn_code, lccode, stdcode, desc, pb_user_create )values('S', '260052', '260052', '260052', 'ค่าตรวจสุขภาพประจำปี', 'G');
insert into fnm_code_xml(fn_type, fn_code, lccode, stdcode, desc, pb_user_create )values('S', '111211', '111211', '111211', 'ค่าบริการพนักงานดูแลเด็ก', 'G');
insert into fnm_code_xml(fn_type, fn_code, lccode, stdcode, desc, pb_user_create )values('S', '260103', '260103', '260103', 'ค่าซักผ้า', 'G');
insert into fnm_code_xml(fn_type, fn_code, lccode, stdcode, desc, pb_user_create )values('S', '800009', '800009', '800009', 'ค่าสนับสนุนบัตรเดิน-วิ่ง VIP   (ราคาใบละ1200 บาท)', 'G');
insert into fnm_code_xml(fn_type, fn_code, lccode, stdcode, desc, pb_user_create )values('S', '111401', '111401', '111401', 'ค่าบริการชุดเหมาจ่าย', 'G');
insert into fnm_code_xml(fn_type, fn_code, lccode, stdcode, desc, pb_user_create )values('S', '260000', '260000', '260000', 'ค่าบริการอื่นๆ', 'G');
insert into fnm_code_xml(fn_type, fn_code, lccode, stdcode, desc, pb_user_create )values('S', '800004', '800004', '800004', 'ค่าสนับสนุนงานกอล์ฟการกุศล', 'G');
insert into fnm_code_xml(fn_type, fn_code, lccode, stdcode, desc, pb_user_create )values('S', '260053', '260053', '260053', 'การขยายปากมดลูกและขูกมดลูก', 'G');
insert into fnm_code_xml(fn_type, fn_code, lccode, stdcode, desc, pb_user_create )values('S', '800006', '800006', '800006', 'ค่าสนับสนุนงานวิ่งการกุศล', 'G');
insert into fnm_code_xml(fn_type, fn_code, lccode, stdcode, desc, pb_user_create )values('S', '260112', '260112', '260112', 'ค่าบริการหุ่นยนต์ดูแลผู้สูงอายุ(ดินสอ Mini)', 'G');
insert into fnm_code_xml(fn_type, fn_code, lccode, stdcode, desc, pb_user_create )values('S', '800007', '800007', '800007', 'ค่าชุดสังฆฑานงานวิ่งการกุศล ราคาชุดละ150บาท)', 'G');
insert into fnm_code_xml(fn_type, fn_code, lccode, stdcode, desc, pb_user_create )values('S', '800010', '800010', '800010', 'ค่าสนับสนุนบริจาคเสื้อเกราะกันกระสุนงานวิ่งครั้งที่20(ราคาตัวละ20000บาท)', 'G');
insert into fnm_code_xml(fn_type, fn_code, lccode, stdcode, desc, pb_user_create )values('S', '800011', '800011', '800011', 'ค่าเสื้อมูลนิธิขายพนักงานราคาตัวละ100บาท', 'G');
insert into fnm_code_xml(fn_type, fn_code, lccode, stdcode, desc, pb_user_create )values('S', '800012', '800012', '800012', 'ค่าสมัครเดิน-วิ่งการกุศล(ราคาใบละ359 บาท)', 'G');
insert into fnm_code_xml(fn_type, fn_code, lccode, stdcode, desc, pb_user_create )values('S', '260057', '260057', '260057', 'ค่าบริการอบสมุนไพร', 'G');
insert into fnm_code_xml(fn_type, fn_code, lccode, stdcode, desc, pb_user_create )values('S', '260058', '260058', '260058', 'ค่าบริการนวดรักษา', 'G');
insert into fnm_code_xml(fn_type, fn_code, lccode, stdcode, desc, pb_user_create )values('S', '800015', '800015', '800015', 'ค่าเสื้อโปโลโครงการเพื่อหมาของพ่อราคาตัวละ499บาท', 'G');
insert into fnm_code_xml(fn_type, fn_code, lccode, stdcode, desc, pb_user_create )values('S', '800016', '800016', '800016', 'ค่าเสื้อคอกลมโครงการเพื่อหมาของพ่อราคาตัวละ299บาท', 'G');
insert into fnm_code_xml(fn_type, fn_code, lccode, stdcode, desc, pb_user_create )values('S', '800017', '800017', '800017', 'ค่าตุ๊กตาโครงการเพื่อหมาของพ่อราคาตัวละ399บาท', 'G');
insert into fnm_code_xml(fn_type, fn_code, lccode, stdcode, desc, pb_user_create )values('S', '800018', '800018', '800018', 'ค่าสมัครแข่งขันกอล์ฟการกุศล', 'G');
insert into fnm_code_xml(fn_type, fn_code, lccode, stdcode, desc, pb_user_create )values('S', '120305', '120305', '120305', 'ค่าปฎิบัติการอื่นๆของผู้ประกอบวิชาชีพ ( Other Health Professional Fees)', 'G');
insert into fnm_code_xml(fn_type, fn_code, lccode, stdcode, desc, pb_user_create )values('S', '800019', '800019', '800019', 'ค่าสมัคร เดิน-วิ่ง การกุศล', 'G');
insert into fnm_code_xml(fn_type, fn_code, lccode, stdcode, desc, pb_user_create )values('S', '800020', '800020', '800020', 'ค่าสมัคร เดิน-วิ่ง การกุศล  บัตร VIP ราคา 1200 บาท', 'G');
insert into fnm_code_xml(fn_type, fn_code, lccode, stdcode, desc, pb_user_create )values('S', '11419', '11419', '11419', 'ค่า Set ฉีดยาเข้าเส้นเลือด', 'G');
insert into fnm_code_xml(fn_type, fn_code, lccode, stdcode, desc, pb_user_create )values('S', '111509', '111509', '111509', 'วัคซีนป้องกันโรคอีสุกอีใสเข็ม 1', 'G');
insert into fnm_code_xml(fn_type, fn_code, lccode, stdcode, desc, pb_user_create )values('S', '111510', '111510', '111510', 'วัคซีนป้องกันโรคอีสุกอีใสเข็ม 2', 'G');
insert into fnm_code_xml(fn_type, fn_code, lccode, stdcode, desc, pb_user_create )values('S', '111421', '111421', '111421', 'ค่าSet เย็บแผล', 'G');
insert into fnm_code_xml(fn_type, fn_code, lccode, stdcode, desc, pb_user_create )values('S', '101511', '101511', '101511', 'ค่าวัคซีนป้องกันไข้เลือดออก', 'G');
insert into fnm_code_xml(fn_type, fn_code, lccode, stdcode, desc, pb_user_create )values('S', '111511', '111511', '111511', 'วัคซีนโรคปอด', 'G');
insert into fnm_code_xml(fn_type, fn_code, lccode, stdcode, desc, pb_user_create )values('S', '101513', '101513', '101513', 'ค่าฉีดวัคซีนไวรัสตับอักเสบ A+B  3  เข็ม', 'G');
insert into fnm_code_xml(fn_type, fn_code, lccode, stdcode, desc, pb_user_create )values('S', '110710', '110710', '110710', 'ค่าส่องกล้องพิเศษ', 'G');
insert into fnm_code_xml(fn_type, fn_code, lccode, stdcode, desc, pb_user_create )values('S', '120114', '120114', '120114', 'ค่า Quantum Chip', 'G');
insert into fnm_code_xml(fn_type, fn_code, lccode, stdcode, desc, pb_user_create )values('S', '260060', '260060', '260060', 'ค่า Video call', 'G');




insert into fnm_code_xml(fn_type, fn_code, lccode, stdcode, desc, pb_user_create )values('S', '110702', '110702', '110702', 'อุปกรณ์ของใช้และเครื่องมือทางการแพทย์ในห้องผ่าตัด', 'B');
insert into fnm_code_xml(fn_type, fn_code, lccode, stdcode, desc, pb_user_create )values('S', '111404', '111404', '111404', 'ค่าทำแผล', 'B');
insert into fnm_code_xml(fn_type, fn_code, lccode, stdcode, desc, pb_user_create )values('S', '111410', '111410', '111410', 'ค่า Set ทำแผล', 'B');
insert into fnm_code_xml(fn_type, fn_code, lccode, stdcode, desc, pb_user_create )values('S', '120301', '120301', '120301', 'ค่าวิสัญญีแพทย์ และ/หรือ วิสัญญีพยาบาล', 'B');
insert into fnm_code_xml(fn_type, fn_code, lccode, stdcode, desc, pb_user_create )values('S', '120303', '120303', '120303', 'ค่าผู้ประกอบวิชาชีพ (พยาบาลช่วยผ่าตัด)', 'B');
insert into fnm_code_xml(fn_type, fn_code, lccode, stdcode, desc, pb_user_create )values('S', '111416', '111416', '111416', 'ค่าเย็บแผล', 'B');