drop table SDT_BILLTRAN;
create table SDT_BILLTRAN
(
    ID bigint GENERATED ALWAYS AS IDENTITY(START WITH 1, INCREMENT BY 1, NO CACHE) primary key,
    PB_CMP_CD           varchar(20) default '' not null, --4+
    --HIS_SessionId       bigint default 0 not null,
    fn_doc_datetime     timestamp,
    HIS_SessionId       varchar(20) default '' not null, --4+
    NHSO_SessionId      varchar(20) default '' not null, --4+
    op_vt_date          date default null,
    op_asgn_date        date default null,
    op_vt_no            int default 0 not null,
    op_asgn_no          int default 0 not null,
    fn_doc_type         varchar(20) default '' not null,
    HN                  varchar(20) default '' not null,
    HN_LOCAL            varchar(20) default '' not null,
    OP_HN               varchar(20) default '' not null, --5+
    pfx                 varchar(100) default '' not null, --5+
    op_name             varchar(255) default '' not null, --5+
    op_sname            varchar(255) default '' not null, --5+
    SessionId           varchar(20) default '' not null, --4+
    Authcode            varchar(20) default '' not null, --7
    DTTran              timestamp default null,
    HCode               varchar(20) default '' not null, --5
    Invno               varchar(20) default '' not null, --9+
    Billno              varchar(20) default '' not null, --9+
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
    pb_send_status      varchar(20) default '' not null,
    PB_USER_CREATE VARCHAR (20) not null default '',
    PB_USER_LAST VARCHAR (20) not null default '',
    PB_USER_NOW VARCHAR (20) not null default '',
    pb_error    varchar(255) not null default '',
    pb_now timestamp default current timestamp,
    send_date_now date,
    send_now timestamp,
    pb_delete VARCHAR (20) default ''
);

drop table SDT_BillItems;

create table SDT_BillItems
(
    ID bigint GENERATED ALWAYS AS IDENTITY(START WITH 1, INCREMENT BY 1, NO CACHE) primary key,
    PB_CMP_CD           varchar(20) not null default '' , --4+
    FN_DOC_TYPE        varchar(20) not null default '' , --4+
    OP_HN              varchar(20) not null default '', --4+
--    OP_HN_LOCAL        varchar(20) not null default '', --4+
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
    PACKSIZE            varchar(255) default '' not null, --5+
    SIGCODE             varchar(255) default '' not null, --5+
    SIGTEXT             varchar(255) default '' not null, --5+
    HIS_SessionId       varchar(20) default '' not null, --4+
    PB_STATUS             varchar(20) not null default '',
    PB_USER_CREATE        VARCHAR (20) not null default '',
    PB_USER_LAST          VARCHAR (20) not null default '',
    PB_USER_NOW           VARCHAR (20) not null default '',
    pb_now                timestamp default current timestamp
);

drop table SDT_BillDisp;
create table SDT_BillDisp
(
       ID bigint GENERATED ALWAYS AS IDENTITY(START WITH 1, INCREMENT BY 1, NO CACHE) primary key,
       PB_CMP_CD           varchar(20) default '' not null, --4+
       FN_DOC_TYPE        varchar(20) default '' not null, --4+
       OP_HN                  varchar(20) default '' not null, --5+
       --NHSO_SessionId      varchar(20) default '' not null, --4+
       op_vt_date          date default null,
       op_asgn_date        date default null,
       op_vt_no            int default 0 not null,
       op_asgn_no          int default 0 not null,
       Dispid              varchar(20) default '' not null, --5+
       Invno               varchar(20) default '' not null, --5+
       PID                 varchar(20) default '' not null, --5+
       Prescdt             timestamp,
       Dispdt              timestamp,
       PRESCB              varchar(20) default '' not null, --5+
       Itemcnt             int default 0 not null,
       ChargeAmt           double default 0 not null,
       ClaimAmt            double default 0 not null,
       PAID                double default 0 not null,
       OtherPay            double default 0 not null,
       Reimburser          varchar(20) default '' not null, --5+
       BenefitPlan         varchar(20) default '' not null, --5+
       DispeStat           varchar(20) default '' not null, --5+
       SvId                varchar(20) default '' not null, --5+
       DayCover            varchar(20) default '' not null, --5+
       HIS_SessionId       varchar(20) default '' not null, --4+
       PB_STATUS             varchar(20) not null default '',
       PB_USER_CREATE        VARCHAR (20) not null default '',
       PB_USER_LAST          VARCHAR (20) not null default '',
       PB_USER_NOW           VARCHAR (20) not null default '',
       pb_now                timestamp default current timestamp
);

drop table SDT_BillDispItems;
create table SDT_BillDispItems
(
       ID bigint GENERATED ALWAYS AS IDENTITY(START WITH 1, INCREMENT BY 1, NO CACHE) primary key,
       PB_CMP_CD           varchar(20) default '' not null, --4+
       FN_DOC_TYPE         varchar(20) default '' not null, --4+
       OP_HN               varchar(20) default '' not null, --4+
--       OP_HN_LOCAL         varchar(20) default '' not null, --4+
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
       HIS_SessionId       varchar(20) default '' not null, --4+
       PB_STATUS             varchar(20) not null default '',
       PB_USER_CREATE        VARCHAR (20) not null default '',
       PB_USER_LAST          VARCHAR (20) not null default '',
       PB_USER_NOW           VARCHAR (20) not null default '',
       pb_now                timestamp default current timestamp
);

drop table SDT_OPServices;
create table SDT_OPServices
(
       ID bigint GENERATED ALWAYS AS IDENTITY(START WITH 1, INCREMENT BY 1, NO CACHE) primary key,
       PB_CMP_CD           varchar(20) default '' not null, --4+
       FN_DOC_TYPE         varchar(20) default '' not null, --4+
       OP_HN               varchar(20) default '' not null, --4+
       op_vt_date          date default null,
       op_asgn_date        date default null,
       op_vt_no            int default 0 not null,
       op_asgn_no          int default 0 not null,
       Invno               varchar(20) default '' not null, --5+
       SvId                varchar(20) default '' not null, --5+
       Classx               varchar(20) default '' not null, --5+
       HCode               varchar(20) default '' not null, --5+
       PID                 varchar(20) default '' not null, --5+
       CareAccount         varchar(20) default '' not null, --5+
       TypeServ            varchar(20) default '' not null, --5+
       TypeIn              varchar(20) default '' not null, --5+
       TypeOut             varchar(20) default '' not null, --5+
       DTAppoint           varchar(20) default '' not null, --5+
       SvPID               varchar(20) default '' not null, --5+
       Clinic              varchar(20) default '' not null, --5+
       BegDT               timestamp default null,
       EndDT               timestamp default null,
       LcCode              varchar(20) default '' not null, --5+
       CodeSet             varchar(20) default '' not null, --5+
       STDCode             varchar(20) default '' not null, --5+
       SvCharge            double default 0 not null,
       Completion          varchar(20) default '' not null, --5+
       SvTxCode            varchar(20) default '' not null, --5+
       ClaimCat            varchar(20) default '' not null, --5+
       OrderId             int default 0 not null,
       HIS_SessionId       varchar(20) default '' not null, --4+
       PB_STATUS           varchar(20) not null default '',
       PB_USER_CREATE      VARCHAR (20) not null default '',
       PB_USER_LAST        VARCHAR (20) not null default '',
       PB_USER_NOW         VARCHAR (20) not null default '',
       pb_now              timestamp default current timestamp
);

drop table SDT_OPDx;
create table SDT_OPDx
(
       ID bigint GENERATED ALWAYS AS IDENTITY(START WITH 1, INCREMENT BY 1, NO CACHE) primary key,
       PB_CMP_CD           varchar(20) default '' not null, --4+
       FN_DOC_TYPE         varchar(20) default '' not null, --4+
       OP_HN               varchar(20) default '' not null, --4+
       op_vt_date          date default null,
       op_asgn_date        date default null,
       op_vt_no            int default 0 not null,
       op_asgn_no          int default 0 not null,
       Invno               varchar(20) default '' not null, --5+
       classx               varchar(20) default '' not null,
       SvId                varchar(20) default '' not null,
       SL                  int default 0 not null,
       CodeSet             varchar(20) default '' not null,
       Code                varchar(20) default '' not null,
       Desc                varchar(255) default '' not null,
       HIS_SessionId       varchar(20) default '' not null, --4+
       PB_STATUS           varchar(20) not null default '',
       PB_USER_CREATE      VARCHAR (20) not null default '',
       PB_USER_LAST        VARCHAR (20) not null default '',
       PB_USER_NOW         VARCHAR (20) not null default '',
       pb_now              timestamp default current timestamp
);


drop table SDM_ERROR;
create table SDM_ERROR
(
       ID bigint GENERATED ALWAYS AS IDENTITY(START WITH 1, INCREMENT BY 1, NO CACHE) primary key,
       PB_TYPE             varchar(20) not null default '',
       code                varchar(20) not null default '',
       description         varchar(1000) not null default ''
);

drop table SDM_DX;
create table SDM_DX
(
       ID bigint GENERATED ALWAYS AS IDENTITY(START WITH 1, INCREMENT BY 1, NO CACHE) primary key,
       PB_TYPE             varchar(20) not null default '',
       code                varchar(20) not null default '',
       description         varchar(1000) not null default ''
);




--select * from SDM_ERROR;

--create table sdm_patient
--(
--       ID bigint GENERATED ALWAYS AS IDENTITY(START WITH 1, INCREMENT BY 1, NO CACHE) primary key,
--       pb_cmp_cd varchar(20) default '' not null,
--       op_hn     varchar(20) default '' not null,
--       op_hn_local varchar(20) default '' not null,
--       op_id_no varchar(20) default '' not null,
--       pfx      varchar(100) default '' not null,
--       op_name  varchar(255) default '' not null,
--       op_sname varchar(255) default '' not null,
--       PB_USER_CREATE VARCHAR (20) not null default '',
--       PB_USER_LAST VARCHAR (20) not null default '',
--       PB_USER_NOW VARCHAR (20) not null default ''
--)