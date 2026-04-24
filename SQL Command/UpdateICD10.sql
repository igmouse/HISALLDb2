



update PBT_OPD_ICD10H set op_vt_no=20 where pb_cmp_cd='6' and op_hn='2013093346' and op_vt_date='2015-07-03' and op_asgn_date='2015-07-03' and op_asgn_no=20;
update PBT_OPD_ICD10H set op_vt_no=3 where pb_cmp_cd='6' and op_hn='2008199266' and op_vt_date='2015-07-07' and op_asgn_date='2015-07-07' and op_asgn_no=3;
update PBT_OPD_ICD10H set op_vt_no=4 where pb_cmp_cd='6' and op_hn='2008199266' and op_vt_date='2015-07-07' and op_asgn_date='2015-07-07' and op_asgn_no=4;
update PBT_OPD_ICD10H set op_vt_no=5 where pb_cmp_cd='6' and op_hn='2008199266' and op_vt_date='2015-07-07' and op_asgn_date='2015-07-07' and op_asgn_no=5;
update PBT_OPD_ICD10H set op_vt_no=13 where pb_cmp_cd='6' and op_hn='2015062279' and op_vt_date='2015-07-08' and op_asgn_date='2015-07-08' and op_asgn_no=13;
update PBT_OPD_ICD10H set op_vt_no=27 where pb_cmp_cd='6' and op_hn='2008204842' and op_vt_date='2015-07-09' and op_asgn_date='2015-07-09' and op_asgn_no=27;
update PBT_OPD_ICD10H set op_vt_no=1 where pb_cmp_cd='6' and op_hn='2008210117' and op_vt_date='2015-07-15' and op_asgn_date='2015-07-15' and op_asgn_no=1;
update PBT_OPD_ICD10H set op_vt_no=13 where pb_cmp_cd='6' and op_hn='2008210117' and op_vt_date='2015-07-15' and op_asgn_date='2015-07-15' and op_asgn_no=13;
update PBT_OPD_ICD10H set op_vt_no=2 where pb_cmp_cd='6' and op_hn='2008203312' and op_vt_date='2015-07-18' and op_asgn_date='2015-07-18' and op_asgn_no=2;
update PBT_OPD_ICD10H set op_vt_no=4 where pb_cmp_cd='6' and op_hn='2008209081' and op_vt_date='2015-07-20' and op_asgn_date='2015-07-20' and op_asgn_no=4;
update PBT_OPD_ICD10H set op_vt_no=2 where pb_cmp_cd='6' and op_hn='2015019821' and op_vt_date='2015-07-21' and op_asgn_date='2015-07-21' and op_asgn_no=2;
update PBT_OPD_ICD10H set op_vt_no=5 where pb_cmp_cd='6' and op_hn='2014030987' and op_vt_date='2015-07-22' and op_asgn_date='2015-07-22' and op_asgn_no=5;
update PBT_OPD_ICD10H set op_vt_no=3 where pb_cmp_cd='6' and op_hn='2008211201' and op_vt_date='2015-07-28' and op_asgn_date='2015-07-28' and op_asgn_no=3;

update PBT_OPD_ICD10H set op_vt_no=20 where pb_cmp_cd='6' and op_hn='2013093346' and op_vt_date='2015-07-03' and op_asgn_date='2015-07-03' and op_asgn_no=20;

select * from PBT_OPD_ICD10H where pb_cmp_cd='6' and op_hn='2013093346' and op_vt_date='2015-07-03' and op_asgn_date='2015-07-03' and op_asgn_no=20;

select * from PBT_OPD_ICD10H where pb_cmp_cd='6' and op_vt_date='2017-01-01'


update PBT_OPD_ICD10H set op_vt_no=3 where pb_cmp_cd='6' and op_hn='2008199266' and op_vt_date='2015-07-07' and op_asgn_date='2015-07-07' and op_asgn_no=3;

select * from PBT_OPD_ICD10H where pb_cmp_cd='6' and op_hn='2008199266' and op_vt_date='2015-07-07' and op_asgn_date='2015-07-07' and op_asgn_no=3;

-----------------------
create table DB2ADMIN.PBT_OPD_ICD10H
(
 PB_CMP_CD VARCHAR (20) not null,
 OP_HN VARCHAR (15) not null,
 OP_VT_DATE DATE not null,
 OP_VT_NO INTEGER not null,
 OP_ASGN_DATE DATE not null,
 OP_ASGN_NO INTEGER not null,
 ICD10_DR_CD VARCHAR (10),
 PB_USER_CREATE VARCHAR (15),
 PB_USER_LAST VARCHAR (15),
 PB_USER_NOW VARCHAR (15),
 PB_NOW TIMESTAMP default CURRENT TIMESTAMP,
 PB_CHRONIC_DISEASE VARCHAR (15) default '',
 PB_DISEASE_DATE DATE,
 PB_NOTE VARCHAR (255) default '',
 PB_CHRONIC_DISEASE1 VARCHAR (15) default '',
 PB_DISEASE_DATE1 DATE,
 PB_NOTE1 VARCHAR (255) default '',
 PB_CHRONIC_DISEASE2 VARCHAR (15) default '',
 PB_DISEASE_DATE2 DATE,
 PB_NOTE2 VARCHAR (255) default '',
 PB_CHRONIC_DISEASE3 VARCHAR (15) default '',
 PB_DISEASE_DATE3 DATE,
 PB_NOTE3 VARCHAR (255) default '',
 PB_CHRONIC_DISEASE4 VARCHAR (15) default '',
 PB_DISEASE_DATE4 DATE,
 PB_NOTE4 VARCHAR (255) default '',
 PB_CHRONIC_DISEASE5 VARCHAR (15) default '',
 PB_DISEASE_DATE5 DATE,
 PB_NOTE5 VARCHAR (255) default '',
 OP_ICD9_SERVPRIC DOUBLE (8) default 0
);
alter table DB2ADMIN.PBT_OPD_ICD10H
  add constraint PK574 primary key (EM_CMP_CD, EM_CD, EM_CD_PAR);
create index SQL070111153833310 on DB2ADMIN.PBT_OPD_ICD10H (OP_HN, OP_VT_DATE, OP_VT_NO, OP_ASGN_DATE, OP_ASGN_NO, PB_CMP_CD);


create table DB2ADMIN.PBT_OPD_ICD10D
(
 PB_CMP_CD VARCHAR (20) not null,
 OP_HN VARCHAR (15) not null,
 OP_VT_DATE DATE not null,
 OP_VT_NO INTEGER not null,
 OP_ASGN_DATE DATE not null,
 OP_ASGN_NO INTEGER not null,
 ICD10_DIAG_CD VARCHAR (15) not null,
 ICD10_TYPE INTEGER not null,
 ICD10_DIAG_DES VARCHAR (255) default '',
 ID BIGINT default 0
);
alter table DB2ADMIN.PBT_OPD_ICD10D
  add constraint PK575 primary key (OP_HN, OP_VT_DATE, OP_VT_NO, OP_ASGN_DATE, OP_ASGN_NO, ICD10_DIAG_CD, PB_CMP_CD);
alter table DB2ADMIN.PBT_OPD_ICD10D
  add constraint REFPBT_OPD_ICD1176 foreign key (PB_CMP_CD,OP_HN,OP_VT_DATE,OP_VT_NO,OP_ASGN_DATE,OP_ASGN_NO)
  references DB2ADMIN.PBT_OPD_ICD10H(PB_CMP_CD,OP_HN,OP_VT_DATE,OP_VT_NO,OP_ASGN_DATE,OP_ASGN_NO);
create index PK575 on DB2ADMIN.PBT_OPD_ICD10D (OP_HN, OP_VT_DATE, OP_VT_NO, OP_ASGN_DATE, OP_ASGN_NO, ICD10_DIAG_CD, PB_CMP_CD);


create table DB2ADMIN.PBT_OPD_ICD9
(
 PB_CMP_CD VARCHAR (20) not null,
 OP_HN VARCHAR (15) not null,
 OP_VT_DATE DATE not null,
 OP_VT_NO INTEGER not null,
 OP_ASGN_DATE DATE not null,
 OP_ASGN_NO INTEGER not null,
 ICD9_DIAG_CD VARCHAR (15) not null,
 ICD9_DR_CD VARCHAR (15) not null
);
alter table DB2ADMIN.PBT_OPD_ICD9
  add constraint PK577 primary key (OP_HN, OP_VT_DATE, OP_VT_NO, OP_ASGN_DATE, OP_ASGN_NO, ICD9_DIAG_CD, PB_CMP_CD);
alter table DB2ADMIN.PBT_OPD_ICD9
  add constraint REFPBT_OPD_ICD1177 foreign key (PB_CMP_CD           OP_HN               OP_VT_DATE          OP_VT_NO            OP_ASGN_DATE        OP_ASGN_NO)
  references DB2ADMIN.PBT_OPD_ICD10H(PB_CMP_CD           OP_HN               OP_VT_DATE          OP_VT_NO            OP_ASGN_DATE        OP_ASGN_NO);
create index PK577 on DB2ADMIN.PBT_OPD_ICD9 (OP_HN, OP_VT_DATE, OP_VT_NO, OP_ASGN_DATE, OP_ASGN_NO, ICD9_DIAG_CD, PB_CMP_CD);

alter table DB2ADMIN.PBT_OPD_ICD10D
  add constraint REFPBT_OPD_ICD1176 foreign key (PB_CMP_CD,OP_HN,OP_VT_DATE,OP_VT_NO,OP_ASGN_DATE,OP_ASGN_NO)
  references DB2ADMIN.PBT_OPD_ICD10H(PB_CMP_CD,OP_HN,OP_VT_DATE,OP_VT_NO,OP_ASGN_DATE,OP_ASGN_NO);
  
alter table DB2ADMIN.PBT_OPD_ICD9
  add constraint REFPBT_OPD_ICD1177 foreign key (PB_CMP_CD, OP_HN, OP_VT_DATE, OP_VT_NO, OP_ASGN_DATE, OP_ASGN_NO)
  references DB2ADMIN.PBT_OPD_ICD10H(PB_CMP_CD, OP_HN, OP_VT_DATE, OP_VT_NO, OP_ASGN_DATE, OP_ASGN_NO);

alter table DB2ADMIN.PBT_OPD_ICD10D
  drop constraint REFPBT_OPD_ICD1176;
  
alter table DB2ADMIN.PBT_OPD_ICD9
  drop constraint REFPBT_OPD_ICD1177;


update PBT_OPD_ICD10D set op_vt_no=1 where pb_cmp_cd='6' and op_hn='2008207138' and op_vt_date='2015-07-01' and op_asgn_date='2015-07-01' and op_asgn_no=1;
update PBT_OPD_ICD10D set op_vt_no=2 where pb_cmp_cd='6' and op_hn='2008198650' and op_vt_date='2015-07-01' and op_asgn_date='2015-07-01' and op_asgn_no=2;
update PBT_OPD_ICD10D set op_vt_no=3 where pb_cmp_cd='6' and op_hn='2014017810' and op_vt_date='2015-07-01' and op_asgn_date='2015-07-01' and op_asgn_no=3;
update PBT_OPD_ICD10D set op_vt_no=4 where pb_cmp_cd='6' and op_hn='2008209051' and op_vt_date='2015-07-01' and op_asgn_date='2015-07-01' and op_asgn_no=4;
update PBT_OPD_ICD10D set op_vt_no=5 where pb_cmp_cd='6' and op_hn='2008207709' and op_vt_date='2015-07-01' and op_asgn_date='2015-07-01' and op_asgn_no=5;
update PBT_OPD_ICD10D set op_vt_no=6 where pb_cmp_cd='6' and op_hn='2010044070' and op_vt_date='2015-07-01' and op_asgn_date='2015-07-01' and op_asgn_no=6;
update PBT_OPD_ICD10D set op_vt_no=7 where pb_cmp_cd='6' and op_hn='2008206762' and op_vt_date='2015-07-01' and op_asgn_date='2015-07-01' and op_asgn_no=7;
update PBT_OPD_ICD10D set op_vt_no=8 where pb_cmp_cd='6' and op_hn='2008199235' and op_vt_date='2015-07-01' and op_asgn_date='2015-07-01' and op_asgn_no=8;
update PBT_OPD_ICD10D set op_vt_no=9 where pb_cmp_cd='6' and op_hn='2008199340' and op_vt_date='2015-07-01' and op_asgn_date='2015-07-01' and op_asgn_no=9;
update PBT_OPD_ICD10D set op_vt_no=10 where pb_cmp_cd='6' and op_hn='2008197795' and op_vt_date='2015-07-01' and op_asgn_date='2015-07-01' and op_asgn_no=10;
update PBT_OPD_ICD10D set op_vt_no=11 where pb_cmp_cd='6' and op_hn='2008199947' and op_vt_date='2015-07-01' and op_asgn_date='2015-07-01' and op_asgn_no=11;
update PBT_OPD_ICD10D set op_vt_no=12 where pb_cmp_cd='6' and op_hn='2008198814' and op_vt_date='2015-07-01' and op_asgn_date='2015-07-01' and op_asgn_no=12;
update PBT_OPD_ICD10D set op_vt_no=13 where pb_cmp_cd='6' and op_hn='2014138586' and op_vt_date='2015-07-01' and op_asgn_date='2015-07-01' and op_asgn_no=13;
update PBT_OPD_ICD10D set op_vt_no=14 where pb_cmp_cd='6' and op_hn='2008203882' and op_vt_date='2015-07-01' and op_asgn_date='2015-07-01' and op_asgn_no=14;
update PBT_OPD_ICD10D set op_vt_no=1 where pb_cmp_cd='6' and op_hn='2008206125' and op_vt_date='2015-07-02' and op_asgn_date='2015-07-02' and op_asgn_no=1;
update PBT_OPD_ICD10D set op_vt_no=2 where pb_cmp_cd='6' and op_hn='2008203239' and op_vt_date='2015-07-02' and op_asgn_date='2015-07-02' and op_asgn_no=2;
update PBT_OPD_ICD10D set op_vt_no=3 where pb_cmp_cd='6' and op_hn='2008209169' and op_vt_date='2015-07-02' and op_asgn_date='2015-07-02' and op_asgn_no=3;
update PBT_OPD_ICD10D set op_vt_no=4 where pb_cmp_cd='6' and op_hn='2008198309' and op_vt_date='2015-07-02' and op_asgn_date='2015-07-02' and op_asgn_no=4;
update PBT_OPD_ICD10D set op_vt_no=5 where pb_cmp_cd='6' and op_hn='2009024215' and op_vt_date='2015-07-02' and op_asgn_date='2015-07-02' and op_asgn_no=5;
update PBT_OPD_ICD10D set op_vt_no=6 where pb_cmp_cd='6' and op_hn='2008201285' and op_vt_date='2015-07-02' and op_asgn_date='2015-07-02' and op_asgn_no=6;
update PBT_OPD_ICD10D set op_vt_no=7 where pb_cmp_cd='6' and op_hn='2008202182' and op_vt_date='2015-07-02' and op_asgn_date='2015-07-02' and op_asgn_no=7;
update PBT_OPD_ICD10D set op_vt_no=8 where pb_cmp_cd='6' and op_hn='2008200447' and op_vt_date='2015-07-02' and op_asgn_date='2015-07-02' and op_asgn_no=8;
update PBT_OPD_ICD10D set op_vt_no=9 where pb_cmp_cd='6' and op_hn='2009003381' and op_vt_date='2015-07-02' and op_asgn_date='2015-07-02' and op_asgn_no=9;
update PBT_OPD_ICD10D set op_vt_no=10 where pb_cmp_cd='6' and op_hn='2009030688' and op_vt_date='2015-07-02' and op_asgn_date='2015-07-02' and op_asgn_no=10;
update PBT_OPD_ICD10D set op_vt_no=11 where pb_cmp_cd='6' and op_hn='2008197805' and op_vt_date='2015-07-02' and op_asgn_date='2015-07-02' and op_asgn_no=11;
update PBT_OPD_ICD10D set op_vt_no=12 where pb_cmp_cd='6' and op_hn='2008205604' and op_vt_date='2015-07-02' and op_asgn_date='2015-07-02' and op_asgn_no=12;
update PBT_OPD_ICD10D set op_vt_no=13 where pb_cmp_cd='6' and op_hn='2012066000' and op_vt_date='2015-07-02' and op_asgn_date='2015-07-02' and op_asgn_no=13;
update PBT_OPD_ICD10D set op_vt_no=14 where pb_cmp_cd='6' and op_hn='2008208907' and op_vt_date='2015-07-02' and op_asgn_date='2015-07-02' and op_asgn_no=14;
update PBT_OPD_ICD10D set op_vt_no=15 where pb_cmp_cd='6' and op_hn='2015060870' and op_vt_date='2015-07-02' and op_asgn_date='2015-07-02' and op_asgn_no=15;
update PBT_OPD_ICD10D set op_vt_no=16 where pb_cmp_cd='6' and op_hn='2008199083' and op_vt_date='2015-07-02' and op_asgn_date='2015-07-02' and op_asgn_no=16;
update PBT_OPD_ICD10D set op_vt_no=17 where pb_cmp_cd='6' and op_hn='2009002166' and op_vt_date='2015-07-02' and op_asgn_date='2015-07-02' and op_asgn_no=17;
update PBT_OPD_ICD10D set op_vt_no=18 where pb_cmp_cd='6' and op_hn='2008208678' and op_vt_date='2015-07-02' and op_asgn_date='2015-07-02' and op_asgn_no=18;
update PBT_OPD_ICD10D set op_vt_no=19 where pb_cmp_cd='6' and op_hn='2009042823' and op_vt_date='2015-07-02' and op_asgn_date='2015-07-02' and op_asgn_no=19;
update PBT_OPD_ICD10D set op_vt_no=20 where pb_cmp_cd='6' and op_hn='2008201377' and op_vt_date='2015-07-02' and op_asgn_date='2015-07-02' and op_asgn_no=20;
update PBT_OPD_ICD10D set op_vt_no=21 where pb_cmp_cd='6' and op_hn='2008198446' and op_vt_date='2015-07-02' and op_asgn_date='2015-07-02' and op_asgn_no=21;
update PBT_OPD_ICD10D set op_vt_no=22 where pb_cmp_cd='6' and op_hn='2011026063' and op_vt_date='2015-07-02' and op_asgn_date='2015-07-02' and op_asgn_no=22;
update PBT_OPD_ICD10D set op_vt_no=1 where pb_cmp_cd='6' and op_hn='2008199878' and op_vt_date='2015-07-03' and op_asgn_date='2015-07-03' and op_asgn_no=1;
update PBT_OPD_ICD10D set op_vt_no=2 where pb_cmp_cd='6' and op_hn='2008201414' and op_vt_date='2015-07-03' and op_asgn_date='2015-07-03' and op_asgn_no=2;
update PBT_OPD_ICD10D set op_vt_no=3 where pb_cmp_cd='6' and op_hn='2008205665' and op_vt_date='2015-07-03' and op_asgn_date='2015-07-03' and op_asgn_no=3;
update PBT_OPD_ICD10D set op_vt_no=4 where pb_cmp_cd='6' and op_hn='2008197764' and op_vt_date='2015-07-03' and op_asgn_date='2015-07-03' and op_asgn_no=4;
update PBT_OPD_ICD10D set op_vt_no=5 where pb_cmp_cd='6' and op_hn='2015017916' and op_vt_date='2015-07-03' and op_asgn_date='2015-07-03' and op_asgn_no=5;
update PBT_OPD_ICD10D set op_vt_no=6 where pb_cmp_cd='6' and op_hn='2008205978' and op_vt_date='2015-07-03' and op_asgn_date='2015-07-03' and op_asgn_no=6;
update PBT_OPD_ICD10D set op_vt_no=7 where pb_cmp_cd='6' and op_hn='2008210345' and op_vt_date='2015-07-03' and op_asgn_date='2015-07-03' and op_asgn_no=7;
update PBT_OPD_ICD10D set op_vt_no=8 where pb_cmp_cd='6' and op_hn='2015055398' and op_vt_date='2015-07-03' and op_asgn_date='2015-07-03' and op_asgn_no=8;
update PBT_OPD_ICD10D set op_vt_no=9 where pb_cmp_cd='6' and op_hn='2008208975' and op_vt_date='2015-07-03' and op_asgn_date='2015-07-03' and op_asgn_no=9;
update PBT_OPD_ICD10D set op_vt_no=10 where pb_cmp_cd='6' and op_hn='2008208487' and op_vt_date='2015-07-03' and op_asgn_date='2015-07-03' and op_asgn_no=10;
update PBT_OPD_ICD10D set op_vt_no=11 where pb_cmp_cd='6' and op_hn='2008198584' and op_vt_date='2015-07-03' and op_asgn_date='2015-07-03' and op_asgn_no=11;
update PBT_OPD_ICD10D set op_vt_no=12 where pb_cmp_cd='6' and op_hn='2008197844' and op_vt_date='2015-07-03' and op_asgn_date='2015-07-03' and op_asgn_no=12;
update PBT_OPD_ICD10D set op_vt_no=13 where pb_cmp_cd='6' and op_hn='2008207978' and op_vt_date='2015-07-03' and op_asgn_date='2015-07-03' and op_asgn_no=13;
update PBT_OPD_ICD10D set op_vt_no=14 where pb_cmp_cd='6' and op_hn='2008201676' and op_vt_date='2015-07-03' and op_asgn_date='2015-07-03' and op_asgn_no=14;
update PBT_OPD_ICD10D set op_vt_no=15 where pb_cmp_cd='6' and op_hn='2008200744' and op_vt_date='2015-07-03' and op_asgn_date='2015-07-03' and op_asgn_no=15;
update PBT_OPD_ICD10D set op_vt_no=16 where pb_cmp_cd='6' and op_hn='2012013089' and op_vt_date='2015-07-03' and op_asgn_date='2015-07-03' and op_asgn_no=16;
update PBT_OPD_ICD10D set op_vt_no=17 where pb_cmp_cd='6' and op_hn='2008201564' and op_vt_date='2015-07-03' and op_asgn_date='2015-07-03' and op_asgn_no=17;
update PBT_OPD_ICD10D set op_vt_no=18 where pb_cmp_cd='6' and op_hn='2008198935' and op_vt_date='2015-07-03' and op_asgn_date='2015-07-03' and op_asgn_no=18;
update PBT_OPD_ICD10D set op_vt_no=19 where pb_cmp_cd='6' and op_hn='2008198934' and op_vt_date='2015-07-03' and op_asgn_date='2015-07-03' and op_asgn_no=19;
update PBT_OPD_ICD10D set op_vt_no=20 where pb_cmp_cd='6' and op_hn='2013093346' and op_vt_date='2015-07-03' and op_asgn_date='2015-07-03' and op_asgn_no=20;
update PBT_OPD_ICD10D set op_vt_no=21 where pb_cmp_cd='6' and op_hn='2008206361' and op_vt_date='2015-07-03' and op_asgn_date='2015-07-03' and op_asgn_no=21;
update PBT_OPD_ICD10D set op_vt_no=22 where pb_cmp_cd='6' and op_hn='2008209519' and op_vt_date='2015-07-03' and op_asgn_date='2015-07-03' and op_asgn_no=22;
update PBT_OPD_ICD10D set op_vt_no=23 where pb_cmp_cd='6' and op_hn='2008203795' and op_vt_date='2015-07-03' and op_asgn_date='2015-07-03' and op_asgn_no=23;
update PBT_OPD_ICD10D set op_vt_no=24 where pb_cmp_cd='6' and op_hn='2008204640' and op_vt_date='2015-07-03' and op_asgn_date='2015-07-03' and op_asgn_no=24;
update PBT_OPD_ICD10D set op_vt_no=25 where pb_cmp_cd='6' and op_hn='2008197950' and op_vt_date='2015-07-03' and op_asgn_date='2015-07-03' and op_asgn_no=25;
update PBT_OPD_ICD10D set op_vt_no=26 where pb_cmp_cd='6' and op_hn='2008197950' and op_vt_date='2015-07-03' and op_asgn_date='2015-07-03' and op_asgn_no=26;
update PBT_OPD_ICD10D set op_vt_no=27 where pb_cmp_cd='6' and op_hn='2008209519' and op_vt_date='2015-07-03' and op_asgn_date='2015-07-03' and op_asgn_no=27;
update PBT_OPD_ICD10D set op_vt_no=1 where pb_cmp_cd='6' and op_hn='2008203456' and op_vt_date='2015-07-05' and op_asgn_date='2015-07-05' and op_asgn_no=1;
update PBT_OPD_ICD10D set op_vt_no=2 where pb_cmp_cd='6' and op_hn='2008200813' and op_vt_date='2015-07-05' and op_asgn_date='2015-07-05' and op_asgn_no=2;
update PBT_OPD_ICD10D set op_vt_no=1 where pb_cmp_cd='6' and op_hn='2008202943' and op_vt_date='2015-07-06' and op_asgn_date='2015-07-06' and op_asgn_no=1;
update PBT_OPD_ICD10D set op_vt_no=2 where pb_cmp_cd='6' and op_hn='2008198826' and op_vt_date='2015-07-06' and op_asgn_date='2015-07-06' and op_asgn_no=2;
update PBT_OPD_ICD10D set op_vt_no=3 where pb_cmp_cd='6' and op_hn='2008205323' and op_vt_date='2015-07-06' and op_asgn_date='2015-07-06' and op_asgn_no=3;
update PBT_OPD_ICD10D set op_vt_no=4 where pb_cmp_cd='6' and op_hn='2008209051' and op_vt_date='2015-07-06' and op_asgn_date='2015-07-06' and op_asgn_no=4;
update PBT_OPD_ICD10D set op_vt_no=5 where pb_cmp_cd='6' and op_hn='2008199913' and op_vt_date='2015-07-06' and op_asgn_date='2015-07-06' and op_asgn_no=5;
update PBT_OPD_ICD10D set op_vt_no=6 where pb_cmp_cd='6' and op_hn='2015061681' and op_vt_date='2015-07-06' and op_asgn_date='2015-07-06' and op_asgn_no=6;
update PBT_OPD_ICD10D set op_vt_no=7 where pb_cmp_cd='6' and op_hn='2008202163' and op_vt_date='2015-07-06' and op_asgn_date='2015-07-06' and op_asgn_no=7;
update PBT_OPD_ICD10D set op_vt_no=8 where pb_cmp_cd='6' and op_hn='2008200813' and op_vt_date='2015-07-06' and op_asgn_date='2015-07-06' and op_asgn_no=8;
update PBT_OPD_ICD10D set op_vt_no=9 where pb_cmp_cd='6' and op_hn='2008209745' and op_vt_date='2015-07-06' and op_asgn_date='2015-07-06' and op_asgn_no=9;
update PBT_OPD_ICD10D set op_vt_no=10 where pb_cmp_cd='6' and op_hn='2008198826' and op_vt_date='2015-07-06' and op_asgn_date='2015-07-06' and op_asgn_no=10;
update PBT_OPD_ICD10D set op_vt_no=11 where pb_cmp_cd='6' and op_hn='2008202943' and op_vt_date='2015-07-06' and op_asgn_date='2015-07-06' and op_asgn_no=11;
update PBT_OPD_ICD10D set op_vt_no=12 where pb_cmp_cd='6' and op_hn='2008209051' and op_vt_date='2015-07-06' and op_asgn_date='2015-07-06' and op_asgn_no=12;
update PBT_OPD_ICD10D set op_vt_no=13 where pb_cmp_cd='6' and op_hn='2008205323' and op_vt_date='2015-07-06' and op_asgn_date='2015-07-06' and op_asgn_no=13;
update PBT_OPD_ICD10D set op_vt_no=1 where pb_cmp_cd='6' and op_hn='2008197600' and op_vt_date='2015-07-07' and op_asgn_date='2015-07-07' and op_asgn_no=1;
update PBT_OPD_ICD10D set op_vt_no=2 where pb_cmp_cd='6' and op_hn='2008201016' and op_vt_date='2015-07-07' and op_asgn_date='2015-07-07' and op_asgn_no=2;
update PBT_OPD_ICD10D set op_vt_no=3 where pb_cmp_cd='6' and op_hn='2008199266' and op_vt_date='2015-07-07' and op_asgn_date='2015-07-07' and op_asgn_no=3;
update PBT_OPD_ICD10D set op_vt_no=4 where pb_cmp_cd='6' and op_hn='2008199266' and op_vt_date='2015-07-07' and op_asgn_date='2015-07-07' and op_asgn_no=4;
update PBT_OPD_ICD10D set op_vt_no=5 where pb_cmp_cd='6' and op_hn='2008199266' and op_vt_date='2015-07-07' and op_asgn_date='2015-07-07' and op_asgn_no=5;
update PBT_OPD_ICD10D set op_vt_no=6 where pb_cmp_cd='6' and op_hn='2008203316' and op_vt_date='2015-07-07' and op_asgn_date='2015-07-07' and op_asgn_no=6;
update PBT_OPD_ICD10D set op_vt_no=7 where pb_cmp_cd='6' and op_hn='2015062129' and op_vt_date='2015-07-07' and op_asgn_date='2015-07-07' and op_asgn_no=7;
update PBT_OPD_ICD10D set op_vt_no=8 where pb_cmp_cd='6' and op_hn='2008209051' and op_vt_date='2015-07-07' and op_asgn_date='2015-07-07' and op_asgn_no=8;
update PBT_OPD_ICD10D set op_vt_no=1 where pb_cmp_cd='6' and op_hn='2008206466' and op_vt_date='2015-07-08' and op_asgn_date='2015-07-08' and op_asgn_no=1;
update PBT_OPD_ICD10D set op_vt_no=2 where pb_cmp_cd='6' and op_hn='2008203357' and op_vt_date='2015-07-08' and op_asgn_date='2015-07-08' and op_asgn_no=2;
update PBT_OPD_ICD10D set op_vt_no=3 where pb_cmp_cd='6' and op_hn='2008198896' and op_vt_date='2015-07-08' and op_asgn_date='2015-07-08' and op_asgn_no=3;
update PBT_OPD_ICD10D set op_vt_no=4 where pb_cmp_cd='6' and op_hn='2008202570' and op_vt_date='2015-07-08' and op_asgn_date='2015-07-08' and op_asgn_no=4;
update PBT_OPD_ICD10D set op_vt_no=5 where pb_cmp_cd='6' and op_hn='2008200000' and op_vt_date='2015-07-08' and op_asgn_date='2015-07-08' and op_asgn_no=5;
update PBT_OPD_ICD10D set op_vt_no=6 where pb_cmp_cd='6' and op_hn='2008200154' and op_vt_date='2015-07-08' and op_asgn_date='2015-07-08' and op_asgn_no=6;
update PBT_OPD_ICD10D set op_vt_no=7 where pb_cmp_cd='6' and op_hn='2008197483' and op_vt_date='2015-07-08' and op_asgn_date='2015-07-08' and op_asgn_no=7;
update PBT_OPD_ICD10D set op_vt_no=8 where pb_cmp_cd='6' and op_hn='2008209829' and op_vt_date='2015-07-08' and op_asgn_date='2015-07-08' and op_asgn_no=8;
update PBT_OPD_ICD10D set op_vt_no=9 where pb_cmp_cd='6' and op_hn='2010036842' and op_vt_date='2015-07-08' and op_asgn_date='2015-07-08' and op_asgn_no=9;
update PBT_OPD_ICD10D set op_vt_no=10 where pb_cmp_cd='6' and op_hn='2010012884' and op_vt_date='2015-07-08' and op_asgn_date='2015-07-08' and op_asgn_no=10;
update PBT_OPD_ICD10D set op_vt_no=11 where pb_cmp_cd='6' and op_hn='2008202184' and op_vt_date='2015-07-08' and op_asgn_date='2015-07-08' and op_asgn_no=11;
update PBT_OPD_ICD10D set op_vt_no=12 where pb_cmp_cd='6' and op_hn='2008199878' and op_vt_date='2015-07-08' and op_asgn_date='2015-07-08' and op_asgn_no=12;
update PBT_OPD_ICD10D set op_vt_no=13 where pb_cmp_cd='6' and op_hn='2015062279' and op_vt_date='2015-07-08' and op_asgn_date='2015-07-08' and op_asgn_no=13;
update PBT_OPD_ICD10D set op_vt_no=14 where pb_cmp_cd='6' and op_hn='2008198934' and op_vt_date='2015-07-08' and op_asgn_date='2015-07-08' and op_asgn_no=14;
update PBT_OPD_ICD10D set op_vt_no=15 where pb_cmp_cd='6' and op_hn='2008210624' and op_vt_date='2015-07-08' and op_asgn_date='2015-07-08' and op_asgn_no=15;
update PBT_OPD_ICD10D set op_vt_no=16 where pb_cmp_cd='6' and op_hn='2008198455' and op_vt_date='2015-07-08' and op_asgn_date='2015-07-08' and op_asgn_no=16;
update PBT_OPD_ICD10D set op_vt_no=17 where pb_cmp_cd='6' and op_hn='2010012884' and op_vt_date='2015-07-08' and op_asgn_date='2015-07-08' and op_asgn_no=17;
update PBT_OPD_ICD10D set op_vt_no=18 where pb_cmp_cd='6' and op_hn='2008201699' and op_vt_date='2015-07-08' and op_asgn_date='2015-07-08' and op_asgn_no=18;
update PBT_OPD_ICD10D set op_vt_no=19 where pb_cmp_cd='6' and op_hn='2008208756' and op_vt_date='2015-07-08' and op_asgn_date='2015-07-08' and op_asgn_no=19;
update PBT_OPD_ICD10D set op_vt_no=20 where pb_cmp_cd='6' and op_hn='2008200060' and op_vt_date='2015-07-08' and op_asgn_date='2015-07-08' and op_asgn_no=20;
update PBT_OPD_ICD10D set op_vt_no=21 where pb_cmp_cd='6' and op_hn='2008198957' and op_vt_date='2015-07-08' and op_asgn_date='2015-07-08' and op_asgn_no=21;
update PBT_OPD_ICD10D set op_vt_no=22 where pb_cmp_cd='6' and op_hn='2013017605' and op_vt_date='2015-07-08' and op_asgn_date='2015-07-08' and op_asgn_no=22;
update PBT_OPD_ICD10D set op_vt_no=23 where pb_cmp_cd='6' and op_hn='2008207377' and op_vt_date='2015-07-08' and op_asgn_date='2015-07-08' and op_asgn_no=23;
update PBT_OPD_ICD10D set op_vt_no=24 where pb_cmp_cd='6' and op_hn='2008205029' and op_vt_date='2015-07-08' and op_asgn_date='2015-07-08' and op_asgn_no=24;
update PBT_OPD_ICD10D set op_vt_no=25 where pb_cmp_cd='6' and op_hn='2008198793' and op_vt_date='2015-07-08' and op_asgn_date='2015-07-08' and op_asgn_no=25;
update PBT_OPD_ICD10D set op_vt_no=26 where pb_cmp_cd='6' and op_hn='2008197805' and op_vt_date='2015-07-08' and op_asgn_date='2015-07-08' and op_asgn_no=26;
update PBT_OPD_ICD10D set op_vt_no=27 where pb_cmp_cd='6' and op_hn='2008201563' and op_vt_date='2015-07-08' and op_asgn_date='2015-07-08' and op_asgn_no=27;
update PBT_OPD_ICD10D set op_vt_no=28 where pb_cmp_cd='6' and op_hn='2008198793' and op_vt_date='2015-07-08' and op_asgn_date='2015-07-08' and op_asgn_no=28;
update PBT_OPD_ICD10D set op_vt_no=29 where pb_cmp_cd='6' and op_hn='2008198793' and op_vt_date='2015-07-08' and op_asgn_date='2015-07-08' and op_asgn_no=29;
update PBT_OPD_ICD10D set op_vt_no=1 where pb_cmp_cd='6' and op_hn='2008201016' and op_vt_date='2015-07-09' and op_asgn_date='2015-07-09' and op_asgn_no=1;
update PBT_OPD_ICD10D set op_vt_no=2 where pb_cmp_cd='6' and op_hn='2008207247' and op_vt_date='2015-07-09' and op_asgn_date='2015-07-09' and op_asgn_no=2;
update PBT_OPD_ICD10D set op_vt_no=3 where pb_cmp_cd='6' and op_hn='2012105415' and op_vt_date='2015-07-09' and op_asgn_date='2015-07-09' and op_asgn_no=3;
update PBT_OPD_ICD10D set op_vt_no=4 where pb_cmp_cd='6' and op_hn='2008197600' and op_vt_date='2015-07-09' and op_asgn_date='2015-07-09' and op_asgn_no=4;
update PBT_OPD_ICD10D set op_vt_no=5 where pb_cmp_cd='6' and op_hn='2009020574' and op_vt_date='2015-07-09' and op_asgn_date='2015-07-09' and op_asgn_no=5;
update PBT_OPD_ICD10D set op_vt_no=6 where pb_cmp_cd='6' and op_hn='2008199852' and op_vt_date='2015-07-09' and op_asgn_date='2015-07-09' and op_asgn_no=6;
update PBT_OPD_ICD10D set op_vt_no=7 where pb_cmp_cd='6' and op_hn='2011032620' and op_vt_date='2015-07-09' and op_asgn_date='2015-07-09' and op_asgn_no=7;
update PBT_OPD_ICD10D set op_vt_no=8 where pb_cmp_cd='6' and op_hn='2008205604' and op_vt_date='2015-07-09' and op_asgn_date='2015-07-09' and op_asgn_no=8;
update PBT_OPD_ICD10D set op_vt_no=9 where pb_cmp_cd='6' and op_hn='2008201755' and op_vt_date='2015-07-09' and op_asgn_date='2015-07-09' and op_asgn_no=9;
update PBT_OPD_ICD10D set op_vt_no=10 where pb_cmp_cd='6' and op_hn='2008198545' and op_vt_date='2015-07-09' and op_asgn_date='2015-07-09' and op_asgn_no=10;
update PBT_OPD_ICD10D set op_vt_no=11 where pb_cmp_cd='6' and op_hn='2010018705' and op_vt_date='2015-07-09' and op_asgn_date='2015-07-09' and op_asgn_no=11;
update PBT_OPD_ICD10D set op_vt_no=12 where pb_cmp_cd='6' and op_hn='2015062545' and op_vt_date='2015-07-09' and op_asgn_date='2015-07-09' and op_asgn_no=12;
update PBT_OPD_ICD10D set op_vt_no=13 where pb_cmp_cd='6' and op_hn='2010006449' and op_vt_date='2015-07-09' and op_asgn_date='2015-07-09' and op_asgn_no=13;
update PBT_OPD_ICD10D set op_vt_no=14 where pb_cmp_cd='6' and op_hn='2012027204' and op_vt_date='2015-07-09' and op_asgn_date='2015-07-09' and op_asgn_no=14;
update PBT_OPD_ICD10D set op_vt_no=15 where pb_cmp_cd='6' and op_hn='2015062664' and op_vt_date='2015-07-09' and op_asgn_date='2015-07-09' and op_asgn_no=15;
update PBT_OPD_ICD10D set op_vt_no=16 where pb_cmp_cd='6' and op_hn='2010066791' and op_vt_date='2015-07-09' and op_asgn_date='2015-07-09' and op_asgn_no=16;
update PBT_OPD_ICD10D set op_vt_no=17 where pb_cmp_cd='6' and op_hn='2008199376' and op_vt_date='2015-07-09' and op_asgn_date='2015-07-09' and op_asgn_no=17;
update PBT_OPD_ICD10D set op_vt_no=18 where pb_cmp_cd='6' and op_hn='2008208443' and op_vt_date='2015-07-09' and op_asgn_date='2015-07-09' and op_asgn_no=18;
update PBT_OPD_ICD10D set op_vt_no=19 where pb_cmp_cd='6' and op_hn='2008210552' and op_vt_date='2015-07-09' and op_asgn_date='2015-07-09' and op_asgn_no=19;
update PBT_OPD_ICD10D set op_vt_no=20 where pb_cmp_cd='6' and op_hn='2008204490' and op_vt_date='2015-07-09' and op_asgn_date='2015-07-09' and op_asgn_no=20;
update PBT_OPD_ICD10D set op_vt_no=21 where pb_cmp_cd='6' and op_hn='2008208495' and op_vt_date='2015-07-09' and op_asgn_date='2015-07-09' and op_asgn_no=21;
update PBT_OPD_ICD10D set op_vt_no=22 where pb_cmp_cd='6' and op_hn='2008204172' and op_vt_date='2015-07-09' and op_asgn_date='2015-07-09' and op_asgn_no=22;
update PBT_OPD_ICD10D set op_vt_no=23 where pb_cmp_cd='6' and op_hn='2008205029' and op_vt_date='2015-07-09' and op_asgn_date='2015-07-09' and op_asgn_no=23;
update PBT_OPD_ICD10D set op_vt_no=24 where pb_cmp_cd='6' and op_hn='2008197952' and op_vt_date='2015-07-09' and op_asgn_date='2015-07-09' and op_asgn_no=24;
update PBT_OPD_ICD10D set op_vt_no=25 where pb_cmp_cd='6' and op_hn='2015062766' and op_vt_date='2015-07-09' and op_asgn_date='2015-07-09' and op_asgn_no=25;
update PBT_OPD_ICD10D set op_vt_no=26 where pb_cmp_cd='6' and op_hn='2015062771' and op_vt_date='2015-07-09' and op_asgn_date='2015-07-09' and op_asgn_no=26;
update PBT_OPD_ICD10D set op_vt_no=27 where pb_cmp_cd='6' and op_hn='2008204842' and op_vt_date='2015-07-09' and op_asgn_date='2015-07-09' and op_asgn_no=27;
update PBT_OPD_ICD10D set op_vt_no=1 where pb_cmp_cd='6' and op_hn='2015062893' and op_vt_date='2015-07-10' and op_asgn_date='2015-07-10' and op_asgn_no=1;
update PBT_OPD_ICD10D set op_vt_no=2 where pb_cmp_cd='6' and op_hn='2015063274' and op_vt_date='2015-07-10' and op_asgn_date='2015-07-10' and op_asgn_no=2;
update PBT_OPD_ICD10D set op_vt_no=3 where pb_cmp_cd='6' and op_hn='2009047227' and op_vt_date='2015-07-10' and op_asgn_date='2015-07-10' and op_asgn_no=3;
update PBT_OPD_ICD10D set op_vt_no=4 where pb_cmp_cd='6' and op_hn='2015063286' and op_vt_date='2015-07-10' and op_asgn_date='2015-07-10' and op_asgn_no=4;
update PBT_OPD_ICD10D set op_vt_no=1 where pb_cmp_cd='6' and op_hn='2015064194' and op_vt_date='2015-07-11' and op_asgn_date='2015-07-11' and op_asgn_no=1;
update PBT_OPD_ICD10D set op_vt_no=2 where pb_cmp_cd='6' and op_hn='2015064194' and op_vt_date='2015-07-11' and op_asgn_date='2015-07-11' and op_asgn_no=2;
update PBT_OPD_ICD10D set op_vt_no=1 where pb_cmp_cd='6' and op_hn='2009001224' and op_vt_date='2015-07-14' and op_asgn_date='2015-07-14' and op_asgn_no=1;
update PBT_OPD_ICD10D set op_vt_no=2 where pb_cmp_cd='6' and op_hn='2008210319' and op_vt_date='2015-07-14' and op_asgn_date='2015-07-14' and op_asgn_no=2;
update PBT_OPD_ICD10D set op_vt_no=3 where pb_cmp_cd='6' and op_hn='2014084494' and op_vt_date='2015-07-14' and op_asgn_date='2015-07-14' and op_asgn_no=3;
update PBT_OPD_ICD10D set op_vt_no=4 where pb_cmp_cd='6' and op_hn='2008200172' and op_vt_date='2015-07-14' and op_asgn_date='2015-07-14' and op_asgn_no=4;
update PBT_OPD_ICD10D set op_vt_no=5 where pb_cmp_cd='6' and op_hn='2008198096' and op_vt_date='2015-07-14' and op_asgn_date='2015-07-14' and op_asgn_no=5;
update PBT_OPD_ICD10D set op_vt_no=6 where pb_cmp_cd='6' and op_hn='2008201094' and op_vt_date='2015-07-14' and op_asgn_date='2015-07-14' and op_asgn_no=6;
update PBT_OPD_ICD10D set op_vt_no=7 where pb_cmp_cd='6' and op_hn='2008200048' and op_vt_date='2015-07-14' and op_asgn_date='2015-07-14' and op_asgn_no=7;
update PBT_OPD_ICD10D set op_vt_no=8 where pb_cmp_cd='6' and op_hn='2008210319' and op_vt_date='2015-07-14' and op_asgn_date='2015-07-14' and op_asgn_no=8;
update PBT_OPD_ICD10D set op_vt_no=9 where pb_cmp_cd='6' and op_hn='2008201094' and op_vt_date='2015-07-14' and op_asgn_date='2015-07-14' and op_asgn_no=9;
update PBT_OPD_ICD10D set op_vt_no=10 where pb_cmp_cd='6' and op_hn='2015065080' and op_vt_date='2015-07-14' and op_asgn_date='2015-07-14' and op_asgn_no=10;
update PBT_OPD_ICD10D set op_vt_no=11 where pb_cmp_cd='6' and op_hn='2008200374' and op_vt_date='2015-07-14' and op_asgn_date='2015-07-14' and op_asgn_no=11;
update PBT_OPD_ICD10D set op_vt_no=1 where pb_cmp_cd='6' and op_hn='2008210117' and op_vt_date='2015-07-15' and op_asgn_date='2015-07-15' and op_asgn_no=1;
update PBT_OPD_ICD10D set op_vt_no=2 where pb_cmp_cd='6' and op_hn='2008199660' and op_vt_date='2015-07-15' and op_asgn_date='2015-07-15' and op_asgn_no=2;
update PBT_OPD_ICD10D set op_vt_no=3 where pb_cmp_cd='6' and op_hn='2008205771' and op_vt_date='2015-07-15' and op_asgn_date='2015-07-15' and op_asgn_no=3;
update PBT_OPD_ICD10D set op_vt_no=4 where pb_cmp_cd='6' and op_hn='2014088465' and op_vt_date='2015-07-15' and op_asgn_date='2015-07-15' and op_asgn_no=4;
update PBT_OPD_ICD10D set op_vt_no=5 where pb_cmp_cd='6' and op_hn='2008198273' and op_vt_date='2015-07-15' and op_asgn_date='2015-07-15' and op_asgn_no=5;
update PBT_OPD_ICD10D set op_vt_no=6 where pb_cmp_cd='6' and op_hn='2008200768' and op_vt_date='2015-07-15' and op_asgn_date='2015-07-15' and op_asgn_no=6;
update PBT_OPD_ICD10D set op_vt_no=7 where pb_cmp_cd='6' and op_hn='2008201186' and op_vt_date='2015-07-15' and op_asgn_date='2015-07-15' and op_asgn_no=7;
update PBT_OPD_ICD10D set op_vt_no=8 where pb_cmp_cd='6' and op_hn='2008208415' and op_vt_date='2015-07-15' and op_asgn_date='2015-07-15' and op_asgn_no=8;
update PBT_OPD_ICD10D set op_vt_no=9 where pb_cmp_cd='6' and op_hn='2008203904' and op_vt_date='2015-07-15' and op_asgn_date='2015-07-15' and op_asgn_no=9;
update PBT_OPD_ICD10D set op_vt_no=10 where pb_cmp_cd='6' and op_hn='2011003041' and op_vt_date='2015-07-15' and op_asgn_date='2015-07-15' and op_asgn_no=10;
update PBT_OPD_ICD10D set op_vt_no=11 where pb_cmp_cd='6' and op_hn='2008197793' and op_vt_date='2015-07-15' and op_asgn_date='2015-07-15' and op_asgn_no=11;
update PBT_OPD_ICD10D set op_vt_no=12 where pb_cmp_cd='6' and op_hn='2008198466' and op_vt_date='2015-07-15' and op_asgn_date='2015-07-15' and op_asgn_no=12;
update PBT_OPD_ICD10D set op_vt_no=13 where pb_cmp_cd='6' and op_hn='2008210117' and op_vt_date='2015-07-15' and op_asgn_date='2015-07-15' and op_asgn_no=13;
update PBT_OPD_ICD10D set op_vt_no=14 where pb_cmp_cd='6' and op_hn='2008199016' and op_vt_date='2015-07-15' and op_asgn_date='2015-07-15' and op_asgn_no=14;
update PBT_OPD_ICD10D set op_vt_no=15 where pb_cmp_cd='6' and op_hn='2010016996' and op_vt_date='2015-07-15' and op_asgn_date='2015-07-15' and op_asgn_no=15;
update PBT_OPD_ICD10D set op_vt_no=16 where pb_cmp_cd='6' and op_hn='2008201073' and op_vt_date='2015-07-15' and op_asgn_date='2015-07-15' and op_asgn_no=16;
update PBT_OPD_ICD10D set op_vt_no=1 where pb_cmp_cd='6' and op_hn='2009001224' and op_vt_date='2015-07-16' and op_asgn_date='2015-07-16' and op_asgn_no=1;
update PBT_OPD_ICD10D set op_vt_no=2 where pb_cmp_cd='6' and op_hn='2008205299' and op_vt_date='2015-07-16' and op_asgn_date='2015-07-16' and op_asgn_no=2;
update PBT_OPD_ICD10D set op_vt_no=3 where pb_cmp_cd='6' and op_hn='2008210319' and op_vt_date='2015-07-16' and op_asgn_date='2015-07-16' and op_asgn_no=3;
update PBT_OPD_ICD10D set op_vt_no=4 where pb_cmp_cd='6' and op_hn='2008197813' and op_vt_date='2015-07-16' and op_asgn_date='2015-07-16' and op_asgn_no=4;
update PBT_OPD_ICD10D set op_vt_no=5 where pb_cmp_cd='6' and op_hn='2008198306' and op_vt_date='2015-07-16' and op_asgn_date='2015-07-16' and op_asgn_no=5;
update PBT_OPD_ICD10D set op_vt_no=6 where pb_cmp_cd='6' and op_hn='2012007717' and op_vt_date='2015-07-16' and op_asgn_date='2015-07-16' and op_asgn_no=6;
update PBT_OPD_ICD10D set op_vt_no=7 where pb_cmp_cd='6' and op_hn='2008205064' and op_vt_date='2015-07-16' and op_asgn_date='2015-07-16' and op_asgn_no=7;
update PBT_OPD_ICD10D set op_vt_no=8 where pb_cmp_cd='6' and op_hn='2008200172' and op_vt_date='2015-07-16' and op_asgn_date='2015-07-16' and op_asgn_no=8;
update PBT_OPD_ICD10D set op_vt_no=9 where pb_cmp_cd='6' and op_hn='2008200511' and op_vt_date='2015-07-16' and op_asgn_date='2015-07-16' and op_asgn_no=9;
update PBT_OPD_ICD10D set op_vt_no=10 where pb_cmp_cd='6' and op_hn='2008206345' and op_vt_date='2015-07-16' and op_asgn_date='2015-07-16' and op_asgn_no=10;
update PBT_OPD_ICD10D set op_vt_no=11 where pb_cmp_cd='6' and op_hn='2008199122' and op_vt_date='2015-07-16' and op_asgn_date='2015-07-16' and op_asgn_no=11;
update PBT_OPD_ICD10D set op_vt_no=12 where pb_cmp_cd='6' and op_hn='2011026993' and op_vt_date='2015-07-16' and op_asgn_date='2015-07-16' and op_asgn_no=12;
update PBT_OPD_ICD10D set op_vt_no=13 where pb_cmp_cd='6' and op_hn='2008197611' and op_vt_date='2015-07-16' and op_asgn_date='2015-07-16' and op_asgn_no=13;
update PBT_OPD_ICD10D set op_vt_no=14 where pb_cmp_cd='6' and op_hn='2012008475' and op_vt_date='2015-07-16' and op_asgn_date='2015-07-16' and op_asgn_no=14;
update PBT_OPD_ICD10D set op_vt_no=15 where pb_cmp_cd='6' and op_hn='2015012193' and op_vt_date='2015-07-16' and op_asgn_date='2015-07-16' and op_asgn_no=15;
update PBT_OPD_ICD10D set op_vt_no=16 where pb_cmp_cd='6' and op_hn='2008198814' and op_vt_date='2015-07-16' and op_asgn_date='2015-07-16' and op_asgn_no=16;
update PBT_OPD_ICD10D set op_vt_no=17 where pb_cmp_cd='6' and op_hn='2015051754' and op_vt_date='2015-07-16' and op_asgn_date='2015-07-16' and op_asgn_no=17;
update PBT_OPD_ICD10D set op_vt_no=18 where pb_cmp_cd='6' and op_hn='2008201699' and op_vt_date='2015-07-16' and op_asgn_date='2015-07-16' and op_asgn_no=18;
update PBT_OPD_ICD10D set op_vt_no=19 where pb_cmp_cd='6' and op_hn='2008201740' and op_vt_date='2015-07-16' and op_asgn_date='2015-07-16' and op_asgn_no=19;
update PBT_OPD_ICD10D set op_vt_no=20 where pb_cmp_cd='6' and op_hn='2014107276' and op_vt_date='2015-07-16' and op_asgn_date='2015-07-16' and op_asgn_no=20;
update PBT_OPD_ICD10D set op_vt_no=21 where pb_cmp_cd='6' and op_hn='2008199235' and op_vt_date='2015-07-16' and op_asgn_date='2015-07-16' and op_asgn_no=21;
update PBT_OPD_ICD10D set op_vt_no=22 where pb_cmp_cd='6' and op_hn='2008199317' and op_vt_date='2015-07-16' and op_asgn_date='2015-07-16' and op_asgn_no=22;
update PBT_OPD_ICD10D set op_vt_no=23 where pb_cmp_cd='6' and op_hn='2008201073' and op_vt_date='2015-07-16' and op_asgn_date='2015-07-16' and op_asgn_no=23;
update PBT_OPD_ICD10D set op_vt_no=24 where pb_cmp_cd='6' and op_hn='2014018954' and op_vt_date='2015-07-16' and op_asgn_date='2015-07-16' and op_asgn_no=24;
update PBT_OPD_ICD10D set op_vt_no=25 where pb_cmp_cd='6' and op_hn='2008197844' and op_vt_date='2015-07-16' and op_asgn_date='2015-07-16' and op_asgn_no=25;
update PBT_OPD_ICD10D set op_vt_no=26 where pb_cmp_cd='6' and op_hn='2008204612' and op_vt_date='2015-07-16' and op_asgn_date='2015-07-16' and op_asgn_no=26;
update PBT_OPD_ICD10D set op_vt_no=27 where pb_cmp_cd='6' and op_hn='2008200060' and op_vt_date='2015-07-16' and op_asgn_date='2015-07-16' and op_asgn_no=27;
update PBT_OPD_ICD10D set op_vt_no=28 where pb_cmp_cd='6' and op_hn='2008198934' and op_vt_date='2015-07-16' and op_asgn_date='2015-07-16' and op_asgn_no=28;
update PBT_OPD_ICD10D set op_vt_no=29 where pb_cmp_cd='6' and op_hn='2008200838' and op_vt_date='2015-07-16' and op_asgn_date='2015-07-16' and op_asgn_no=29;
update PBT_OPD_ICD10D set op_vt_no=30 where pb_cmp_cd='6' and op_hn='2008210624' and op_vt_date='2015-07-16' and op_asgn_date='2015-07-16' and op_asgn_no=30;
update PBT_OPD_ICD10D set op_vt_no=31 where pb_cmp_cd='6' and op_hn='2008202231' and op_vt_date='2015-07-16' and op_asgn_date='2015-07-16' and op_asgn_no=31;
update PBT_OPD_ICD10D set op_vt_no=32 where pb_cmp_cd='6' and op_hn='2008205029' and op_vt_date='2015-07-16' and op_asgn_date='2015-07-16' and op_asgn_no=32;
update PBT_OPD_ICD10D set op_vt_no=33 where pb_cmp_cd='6' and op_hn='2008209051' and op_vt_date='2015-07-16' and op_asgn_date='2015-07-16' and op_asgn_no=33;
update PBT_OPD_ICD10D set op_vt_no=34 where pb_cmp_cd='6' and op_hn='2008199664' and op_vt_date='2015-07-16' and op_asgn_date='2015-07-16' and op_asgn_no=34;
update PBT_OPD_ICD10D set op_vt_no=35 where pb_cmp_cd='6' and op_hn='2008201787' and op_vt_date='2015-07-16' and op_asgn_date='2015-07-16' and op_asgn_no=35;
update PBT_OPD_ICD10D set op_vt_no=36 where pb_cmp_cd='6' and op_hn='2008208756' and op_vt_date='2015-07-16' and op_asgn_date='2015-07-16' and op_asgn_no=36;
update PBT_OPD_ICD10D set op_vt_no=1 where pb_cmp_cd='6' and op_hn='2008204912' and op_vt_date='2015-07-17' and op_asgn_date='2015-07-17' and op_asgn_no=1;
update PBT_OPD_ICD10D set op_vt_no=1 where pb_cmp_cd='6' and op_hn='2008200497' and op_vt_date='2015-07-18' and op_asgn_date='2015-07-18' and op_asgn_no=1;
update PBT_OPD_ICD10D set op_vt_no=2 where pb_cmp_cd='6' and op_hn='2008203312' and op_vt_date='2015-07-18' and op_asgn_date='2015-07-18' and op_asgn_no=2;
update PBT_OPD_ICD10D set op_vt_no=3 where pb_cmp_cd='6' and op_hn='2008200497' and op_vt_date='2015-07-18' and op_asgn_date='2015-07-18' and op_asgn_no=3;
update PBT_OPD_ICD10D set op_vt_no=1 where pb_cmp_cd='6' and op_hn='2008206887' and op_vt_date='2015-07-20' and op_asgn_date='2015-07-20' and op_asgn_no=1;
update PBT_OPD_ICD10D set op_vt_no=2 where pb_cmp_cd='6' and op_hn='2008200374' and op_vt_date='2015-07-20' and op_asgn_date='2015-07-20' and op_asgn_no=2;
update PBT_OPD_ICD10D set op_vt_no=3 where pb_cmp_cd='6' and op_hn='2010016996' and op_vt_date='2015-07-20' and op_asgn_date='2015-07-20' and op_asgn_no=3;
update PBT_OPD_ICD10D set op_vt_no=4 where pb_cmp_cd='6' and op_hn='2008209081' and op_vt_date='2015-07-20' and op_asgn_date='2015-07-20' and op_asgn_no=4;
update PBT_OPD_ICD10D set op_vt_no=5 where pb_cmp_cd='6' and op_hn='2008201309' and op_vt_date='2015-07-20' and op_asgn_date='2015-07-20' and op_asgn_no=5;
update PBT_OPD_ICD10D set op_vt_no=6 where pb_cmp_cd='6' and op_hn='2012099998' and op_vt_date='2015-07-20' and op_asgn_date='2015-07-20' and op_asgn_no=6;
update PBT_OPD_ICD10D set op_vt_no=7 where pb_cmp_cd='6' and op_hn='2012066000' and op_vt_date='2015-07-20' and op_asgn_date='2015-07-20' and op_asgn_no=7;
update PBT_OPD_ICD10D set op_vt_no=8 where pb_cmp_cd='6' and op_hn='2008206887' and op_vt_date='2015-07-20' and op_asgn_date='2015-07-20' and op_asgn_no=8;
update PBT_OPD_ICD10D set op_vt_no=9 where pb_cmp_cd='6' and op_hn='2008206887' and op_vt_date='2015-07-20' and op_asgn_date='2015-07-20' and op_asgn_no=9;
update PBT_OPD_ICD10D set op_vt_no=10 where pb_cmp_cd='6' and op_hn='2012099998' and op_vt_date='2015-07-20' and op_asgn_date='2015-07-20' and op_asgn_no=10;
update PBT_OPD_ICD10D set op_vt_no=1 where pb_cmp_cd='6' and op_hn='2008197864' and op_vt_date='2015-07-21' and op_asgn_date='2015-07-21' and op_asgn_no=1;
update PBT_OPD_ICD10D set op_vt_no=2 where pb_cmp_cd='6' and op_hn='2015019821' and op_vt_date='2015-07-21' and op_asgn_date='2015-07-21' and op_asgn_no=2;
update PBT_OPD_ICD10D set op_vt_no=3 where pb_cmp_cd='6' and op_hn='2015069325' and op_vt_date='2015-07-21' and op_asgn_date='2015-07-21' and op_asgn_no=3;
update PBT_OPD_ICD10D set op_vt_no=4 where pb_cmp_cd='6' and op_hn='2015069326' and op_vt_date='2015-07-21' and op_asgn_date='2015-07-21' and op_asgn_no=4;
update PBT_OPD_ICD10D set op_vt_no=1 where pb_cmp_cd='6' and op_hn='2012024923' and op_vt_date='2015-07-22' and op_asgn_date='2015-07-22' and op_asgn_no=1;
update PBT_OPD_ICD10D set op_vt_no=2 where pb_cmp_cd='6' and op_hn='2008200228' and op_vt_date='2015-07-22' and op_asgn_date='2015-07-22' and op_asgn_no=2;
update PBT_OPD_ICD10D set op_vt_no=3 where pb_cmp_cd='6' and op_hn='2008200255' and op_vt_date='2015-07-22' and op_asgn_date='2015-07-22' and op_asgn_no=3;
update PBT_OPD_ICD10D set op_vt_no=4 where pb_cmp_cd='6' and op_hn='2008200172' and op_vt_date='2015-07-22' and op_asgn_date='2015-07-22' and op_asgn_no=4;
update PBT_OPD_ICD10D set op_vt_no=5 where pb_cmp_cd='6' and op_hn='2014030987' and op_vt_date='2015-07-22' and op_asgn_date='2015-07-22' and op_asgn_no=5;
update PBT_OPD_ICD10D set op_vt_no=6 where pb_cmp_cd='6' and op_hn='2011028954' and op_vt_date='2015-07-22' and op_asgn_date='2015-07-22' and op_asgn_no=6;
update PBT_OPD_ICD10D set op_vt_no=7 where pb_cmp_cd='6' and op_hn='2009025080' and op_vt_date='2015-07-22' and op_asgn_date='2015-07-22' and op_asgn_no=7;
update PBT_OPD_ICD10D set op_vt_no=8 where pb_cmp_cd='6' and op_hn='2008204373' and op_vt_date='2015-07-22' and op_asgn_date='2015-07-22' and op_asgn_no=8;
update PBT_OPD_ICD10D set op_vt_no=9 where pb_cmp_cd='6' and op_hn='2009017497' and op_vt_date='2015-07-22' and op_asgn_date='2015-07-22' and op_asgn_no=9;
update PBT_OPD_ICD10D set op_vt_no=10 where pb_cmp_cd='6' and op_hn='2014106308' and op_vt_date='2015-07-22' and op_asgn_date='2015-07-22' and op_asgn_no=10;
update PBT_OPD_ICD10D set op_vt_no=11 where pb_cmp_cd='6' and op_hn='2008200172' and op_vt_date='2015-07-22' and op_asgn_date='2015-07-22' and op_asgn_no=11;
update PBT_OPD_ICD10D set op_vt_no=12 where pb_cmp_cd='6' and op_hn='2008211456' and op_vt_date='2015-07-22' and op_asgn_date='2015-07-22' and op_asgn_no=12;
update PBT_OPD_ICD10D set op_vt_no=13 where pb_cmp_cd='6' and op_hn='2008198309' and op_vt_date='2015-07-22' and op_asgn_date='2015-07-22' and op_asgn_no=13;
update PBT_OPD_ICD10D set op_vt_no=14 where pb_cmp_cd='6' and op_hn='2008210203' and op_vt_date='2015-07-22' and op_asgn_date='2015-07-22' and op_asgn_no=14;
update PBT_OPD_ICD10D set op_vt_no=15 where pb_cmp_cd='6' and op_hn='2008207596' and op_vt_date='2015-07-22' and op_asgn_date='2015-07-22' and op_asgn_no=15;
update PBT_OPD_ICD10D set op_vt_no=16 where pb_cmp_cd='6' and op_hn='2008202184' and op_vt_date='2015-07-22' and op_asgn_date='2015-07-22' and op_asgn_no=16;
update PBT_OPD_ICD10D set op_vt_no=17 where pb_cmp_cd='6' and op_hn='2008198955' and op_vt_date='2015-07-22' and op_asgn_date='2015-07-22' and op_asgn_no=17;
update PBT_OPD_ICD10D set op_vt_no=18 where pb_cmp_cd='6' and op_hn='2008199226' and op_vt_date='2015-07-22' and op_asgn_date='2015-07-22' and op_asgn_no=18;
update PBT_OPD_ICD10D set op_vt_no=19 where pb_cmp_cd='6' and op_hn='2008313127' and op_vt_date='2015-07-22' and op_asgn_date='2015-07-22' and op_asgn_no=19;
update PBT_OPD_ICD10D set op_vt_no=20 where pb_cmp_cd='6' and op_hn='2008199572' and op_vt_date='2015-07-22' and op_asgn_date='2015-07-22' and op_asgn_no=20;
update PBT_OPD_ICD10D set op_vt_no=21 where pb_cmp_cd='6' and op_hn='2008200374' and op_vt_date='2015-07-22' and op_asgn_date='2015-07-22' and op_asgn_no=21;
update PBT_OPD_ICD10D set op_vt_no=22 where pb_cmp_cd='6' and op_hn='2008198797' and op_vt_date='2015-07-22' and op_asgn_date='2015-07-22' and op_asgn_no=22;
update PBT_OPD_ICD10D set op_vt_no=23 where pb_cmp_cd='6' and op_hn='2008198826' and op_vt_date='2015-07-22' and op_asgn_date='2015-07-22' and op_asgn_no=23;
update PBT_OPD_ICD10D set op_vt_no=24 where pb_cmp_cd='6' and op_hn='2008205665' and op_vt_date='2015-07-22' and op_asgn_date='2015-07-22' and op_asgn_no=24;
update PBT_OPD_ICD10D set op_vt_no=25 where pb_cmp_cd='6' and op_hn='2008199486' and op_vt_date='2015-07-22' and op_asgn_date='2015-07-22' and op_asgn_no=25;
update PBT_OPD_ICD10D set op_vt_no=1 where pb_cmp_cd='6' and op_hn='2008201605' and op_vt_date='2015-07-23' and op_asgn_date='2015-07-23' and op_asgn_no=1;
update PBT_OPD_ICD10D set op_vt_no=2 where pb_cmp_cd='6' and op_hn='2008201081' and op_vt_date='2015-07-23' and op_asgn_date='2015-07-23' and op_asgn_no=2;
update PBT_OPD_ICD10D set op_vt_no=3 where pb_cmp_cd='6' and op_hn='2014007293' and op_vt_date='2015-07-23' and op_asgn_date='2015-07-23' and op_asgn_no=3;
update PBT_OPD_ICD10D set op_vt_no=4 where pb_cmp_cd='6' and op_hn='2008211618' and op_vt_date='2015-07-23' and op_asgn_date='2015-07-23' and op_asgn_no=4;
update PBT_OPD_ICD10D set op_vt_no=5 where pb_cmp_cd='6' and op_hn='2008205017' and op_vt_date='2015-07-23' and op_asgn_date='2015-07-23' and op_asgn_no=5;
update PBT_OPD_ICD10D set op_vt_no=6 where pb_cmp_cd='6' and op_hn='2008206775' and op_vt_date='2015-07-23' and op_asgn_date='2015-07-23' and op_asgn_no=6;
update PBT_OPD_ICD10D set op_vt_no=7 where pb_cmp_cd='6' and op_hn='2008206463' and op_vt_date='2015-07-23' and op_asgn_date='2015-07-23' and op_asgn_no=7;
update PBT_OPD_ICD10D set op_vt_no=8 where pb_cmp_cd='6' and op_hn='2008201042' and op_vt_date='2015-07-23' and op_asgn_date='2015-07-23' and op_asgn_no=8;
update PBT_OPD_ICD10D set op_vt_no=9 where pb_cmp_cd='6' and op_hn='2008198918' and op_vt_date='2015-07-23' and op_asgn_date='2015-07-23' and op_asgn_no=9;
update PBT_OPD_ICD10D set op_vt_no=10 where pb_cmp_cd='6' and op_hn='2008198918' and op_vt_date='2015-07-23' and op_asgn_date='2015-07-23' and op_asgn_no=10;
update PBT_OPD_ICD10D set op_vt_no=11 where pb_cmp_cd='6' and op_hn='2008205590' and op_vt_date='2015-07-23' and op_asgn_date='2015-07-23' and op_asgn_no=11;
update PBT_OPD_ICD10D set op_vt_no=12 where pb_cmp_cd='6' and op_hn='2008201553' and op_vt_date='2015-07-23' and op_asgn_date='2015-07-23' and op_asgn_no=12;
update PBT_OPD_ICD10D set op_vt_no=13 where pb_cmp_cd='6' and op_hn='2008200051' and op_vt_date='2015-07-23' and op_asgn_date='2015-07-23' and op_asgn_no=13;
update PBT_OPD_ICD10D set op_vt_no=14 where pb_cmp_cd='6' and op_hn='2008197760' and op_vt_date='2015-07-23' and op_asgn_date='2015-07-23' and op_asgn_no=14;
update PBT_OPD_ICD10D set op_vt_no=15 where pb_cmp_cd='6' and op_hn='2008201656' and op_vt_date='2015-07-23' and op_asgn_date='2015-07-23' and op_asgn_no=15;
update PBT_OPD_ICD10D set op_vt_no=16 where pb_cmp_cd='6' and op_hn='2008201814' and op_vt_date='2015-07-23' and op_asgn_date='2015-07-23' and op_asgn_no=16;
update PBT_OPD_ICD10D set op_vt_no=17 where pb_cmp_cd='6' and op_hn='2008200208' and op_vt_date='2015-07-23' and op_asgn_date='2015-07-23' and op_asgn_no=17;
update PBT_OPD_ICD10D set op_vt_no=19 where pb_cmp_cd='6' and op_hn='2008197587' and op_vt_date='2015-07-23' and op_asgn_date='2015-07-23' and op_asgn_no=19;
update PBT_OPD_ICD10D set op_vt_no=20 where pb_cmp_cd='6' and op_hn='2008197587' and op_vt_date='2015-07-23' and op_asgn_date='2015-07-23' and op_asgn_no=20;
update PBT_OPD_ICD10D set op_vt_no=21 where pb_cmp_cd='6' and op_hn='2008197844' and op_vt_date='2015-07-23' and op_asgn_date='2015-07-23' and op_asgn_no=21;
update PBT_OPD_ICD10D set op_vt_no=22 where pb_cmp_cd='6' and op_hn='2015061681' and op_vt_date='2015-07-23' and op_asgn_date='2015-07-23' and op_asgn_no=22;
update PBT_OPD_ICD10D set op_vt_no=23 where pb_cmp_cd='6' and op_hn='2008200888' and op_vt_date='2015-07-23' and op_asgn_date='2015-07-23' and op_asgn_no=23;
update PBT_OPD_ICD10D set op_vt_no=1 where pb_cmp_cd='6' and op_hn='2008201553' and op_vt_date='2015-07-24' and op_asgn_date='2015-07-24' and op_asgn_no=1;
update PBT_OPD_ICD10D set op_vt_no=1 where pb_cmp_cd='6' and op_hn='2015009064' and op_vt_date='2015-07-25' and op_asgn_date='2015-07-25' and op_asgn_no=1;
update PBT_OPD_ICD10D set op_vt_no=1 where pb_cmp_cd='6' and op_hn='2015071873' and op_vt_date='2015-07-28' and op_asgn_date='2015-07-28' and op_asgn_no=1;
update PBT_OPD_ICD10D set op_vt_no=2 where pb_cmp_cd='6' and op_hn='2008204903' and op_vt_date='2015-07-28' and op_asgn_date='2015-07-28' and op_asgn_no=2;
update PBT_OPD_ICD10D set op_vt_no=3 where pb_cmp_cd='6' and op_hn='2008211201' and op_vt_date='2015-07-28' and op_asgn_date='2015-07-28' and op_asgn_no=3;
update PBT_OPD_ICD10D set op_vt_no=4 where pb_cmp_cd='6' and op_hn='2008204912' and op_vt_date='2015-07-28' and op_asgn_date='2015-07-28' and op_asgn_no=4;
update PBT_OPD_ICD10D set op_vt_no=5 where pb_cmp_cd='6' and op_hn='2010016996' and op_vt_date='2015-07-28' and op_asgn_date='2015-07-28' and op_asgn_no=5;
update PBT_OPD_ICD10D set op_vt_no=6 where pb_cmp_cd='6' and op_hn='2012007717' and op_vt_date='2015-07-28' and op_asgn_date='2015-07-28' and op_asgn_no=6;
update PBT_OPD_ICD10D set op_vt_no=7 where pb_cmp_cd='6' and op_hn='2014007719' and op_vt_date='2015-07-28' and op_asgn_date='2015-07-28' and op_asgn_no=7;
update PBT_OPD_ICD10D set op_vt_no=8 where pb_cmp_cd='6' and op_hn='2008201676' and op_vt_date='2015-07-28' and op_asgn_date='2015-07-28' and op_asgn_no=8;
update PBT_OPD_ICD10D set op_vt_no=9 where pb_cmp_cd='6' and op_hn='2008199402' and op_vt_date='2015-07-28' and op_asgn_date='2015-07-28' and op_asgn_no=9;
update PBT_OPD_ICD10D set op_vt_no=1 where pb_cmp_cd='6' and op_hn='2008199913' and op_vt_date='2015-07-29' and op_asgn_date='2015-07-29' and op_asgn_no=1;
update PBT_OPD_ICD10D set op_vt_no=2 where pb_cmp_cd='6' and op_hn='2008199283' and op_vt_date='2015-07-29' and op_asgn_date='2015-07-29' and op_asgn_no=2;
update PBT_OPD_ICD10D set op_vt_no=3 where pb_cmp_cd='6' and op_hn='2008207840' and op_vt_date='2015-07-29' and op_asgn_date='2015-07-29' and op_asgn_no=3;
update PBT_OPD_ICD10D set op_vt_no=4 where pb_cmp_cd='6' and op_hn='2008206965' and op_vt_date='2015-07-29' and op_asgn_date='2015-07-29' and op_asgn_no=4;
update PBT_OPD_ICD10D set op_vt_no=5 where pb_cmp_cd='6' and op_hn='2008199805' and op_vt_date='2015-07-29' and op_asgn_date='2015-07-29' and op_asgn_no=5;
update PBT_OPD_ICD10D set op_vt_no=6 where pb_cmp_cd='6' and op_hn='2008199936' and op_vt_date='2015-07-29' and op_asgn_date='2015-07-29' and op_asgn_no=6;
update PBT_OPD_ICD10D set op_vt_no=7 where pb_cmp_cd='6' and op_hn='2008201369' and op_vt_date='2015-07-29' and op_asgn_date='2015-07-29' and op_asgn_no=7;
update PBT_OPD_ICD10D set op_vt_no=8 where pb_cmp_cd='6' and op_hn='2008205299' and op_vt_date='2015-07-29' and op_asgn_date='2015-07-29' and op_asgn_no=8;
update PBT_OPD_ICD10D set op_vt_no=9 where pb_cmp_cd='6' and op_hn='2012073505' and op_vt_date='2015-07-29' and op_asgn_date='2015-07-29' and op_asgn_no=9;
update PBT_OPD_ICD10D set op_vt_no=10 where pb_cmp_cd='6' and op_hn='2009003381' and op_vt_date='2015-07-29' and op_asgn_date='2015-07-29' and op_asgn_no=10;
update PBT_OPD_ICD10D set op_vt_no=11 where pb_cmp_cd='6' and op_hn='2008199905' and op_vt_date='2015-07-29' and op_asgn_date='2015-07-29' and op_asgn_no=11;
update PBT_OPD_ICD10D set op_vt_no=12 where pb_cmp_cd='6' and op_hn='2015051750' and op_vt_date='2015-07-29' and op_asgn_date='2015-07-29' and op_asgn_no=12;
update PBT_OPD_ICD10D set op_vt_no=13 where pb_cmp_cd='6' and op_hn='2008201699' and op_vt_date='2015-07-29' and op_asgn_date='2015-07-29' and op_asgn_no=13;
update PBT_OPD_ICD10D set op_vt_no=14 where pb_cmp_cd='6' and op_hn='2010066791' and op_vt_date='2015-07-29' and op_asgn_date='2015-07-29' and op_asgn_no=14;
update PBT_OPD_ICD10D set op_vt_no=15 where pb_cmp_cd='6' and op_hn='2008205029' and op_vt_date='2015-07-29' and op_asgn_date='2015-07-29' and op_asgn_no=15;
update PBT_OPD_ICD10D set op_vt_no=16 where pb_cmp_cd='6' and op_hn='2015051754' and op_vt_date='2015-07-29' and op_asgn_date='2015-07-29' and op_asgn_no=16;
update PBT_OPD_ICD10D set op_vt_no=17 where pb_cmp_cd='6' and op_hn='2012106435' and op_vt_date='2015-07-29' and op_asgn_date='2015-07-29' and op_asgn_no=17;
update PBT_OPD_ICD10D set op_vt_no=18 where pb_cmp_cd='6' and op_hn='2008199694' and op_vt_date='2015-07-29' and op_asgn_date='2015-07-29' and op_asgn_no=18;
update PBT_OPD_ICD10D set op_vt_no=19 where pb_cmp_cd='6' and op_hn='2008200956' and op_vt_date='2015-07-29' and op_asgn_date='2015-07-29' and op_asgn_no=19;
update PBT_OPD_ICD10D set op_vt_no=20 where pb_cmp_cd='6' and op_hn='2008202899' and op_vt_date='2015-07-29' and op_asgn_date='2015-07-29' and op_asgn_no=20;
update PBT_OPD_ICD10D set op_vt_no=21 where pb_cmp_cd='6' and op_hn='2012066000' and op_vt_date='2015-07-29' and op_asgn_date='2015-07-29' and op_asgn_no=21;
update PBT_OPD_ICD10D set op_vt_no=22 where pb_cmp_cd='6' and op_hn='2008210552' and op_vt_date='2015-07-29' and op_asgn_date='2015-07-29' and op_asgn_no=22;
update PBT_OPD_ICD10D set op_vt_no=23 where pb_cmp_cd='6' and op_hn='2008198934' and op_vt_date='2015-07-29' and op_asgn_date='2015-07-29' and op_asgn_no=23;
update PBT_OPD_ICD10D set op_vt_no=24 where pb_cmp_cd='6' and op_hn='2008197700' and op_vt_date='2015-07-29' and op_asgn_date='2015-07-29' and op_asgn_no=24;
update PBT_OPD_ICD10D set op_vt_no=25 where pb_cmp_cd='6' and op_hn='2008201787' and op_vt_date='2015-07-29' and op_asgn_date='2015-07-29' and op_asgn_no=25;
update PBT_OPD_ICD10D set op_vt_no=26 where pb_cmp_cd='6' and op_hn='2008197952' and op_vt_date='2015-07-29' and op_asgn_date='2015-07-29' and op_asgn_no=26;
update PBT_OPD_ICD10D set op_vt_no=27 where pb_cmp_cd='6' and op_hn='2013017605' and op_vt_date='2015-07-29' and op_asgn_date='2015-07-29' and op_asgn_no=27;
update PBT_OPD_ICD10D set op_vt_no=28 where pb_cmp_cd='6' and op_hn='2008200060' and op_vt_date='2015-07-29' and op_asgn_date='2015-07-29' and op_asgn_no=28;


select * from PBT_OPD_ICD10H where pb_cmp_cd='6' and op_hn='2008207138' and op_vt_date='2015-07-01' and op_asgn_date='2015-07-01' and op_asgn_no=1;

update PBT_OPD_ICD10H set op_vt_no=1 where pb_cmp_cd='6' and op_hn='2008207138' and op_vt_date='2015-07-01' and op_asgn_date='2015-07-01' and op_asgn_no=1;
update PBT_OPD_ICD10H set op_vt_no=2 where pb_cmp_cd='6' and op_hn='2008198650' and op_vt_date='2015-07-01' and op_asgn_date='2015-07-01' and op_asgn_no=2;
update PBT_OPD_ICD10H set op_vt_no=3 where pb_cmp_cd='6' and op_hn='2014017810' and op_vt_date='2015-07-01' and op_asgn_date='2015-07-01' and op_asgn_no=3;
update PBT_OPD_ICD10H set op_vt_no=4 where pb_cmp_cd='6' and op_hn='2008209051' and op_vt_date='2015-07-01' and op_asgn_date='2015-07-01' and op_asgn_no=4;
update PBT_OPD_ICD10H set op_vt_no=5 where pb_cmp_cd='6' and op_hn='2008207709' and op_vt_date='2015-07-01' and op_asgn_date='2015-07-01' and op_asgn_no=5;
update PBT_OPD_ICD10H set op_vt_no=6 where pb_cmp_cd='6' and op_hn='2010044070' and op_vt_date='2015-07-01' and op_asgn_date='2015-07-01' and op_asgn_no=6;
update PBT_OPD_ICD10H set op_vt_no=7 where pb_cmp_cd='6' and op_hn='2008206762' and op_vt_date='2015-07-01' and op_asgn_date='2015-07-01' and op_asgn_no=7;
update PBT_OPD_ICD10H set op_vt_no=8 where pb_cmp_cd='6' and op_hn='2008199235' and op_vt_date='2015-07-01' and op_asgn_date='2015-07-01' and op_asgn_no=8;
update PBT_OPD_ICD10H set op_vt_no=9 where pb_cmp_cd='6' and op_hn='2008199340' and op_vt_date='2015-07-01' and op_asgn_date='2015-07-01' and op_asgn_no=9;
update PBT_OPD_ICD10H set op_vt_no=10 where pb_cmp_cd='6' and op_hn='2008197795' and op_vt_date='2015-07-01' and op_asgn_date='2015-07-01' and op_asgn_no=10;
update PBT_OPD_ICD10H set op_vt_no=11 where pb_cmp_cd='6' and op_hn='2008199947' and op_vt_date='2015-07-01' and op_asgn_date='2015-07-01' and op_asgn_no=11;
update PBT_OPD_ICD10H set op_vt_no=12 where pb_cmp_cd='6' and op_hn='2008198814' and op_vt_date='2015-07-01' and op_asgn_date='2015-07-01' and op_asgn_no=12;
update PBT_OPD_ICD10H set op_vt_no=13 where pb_cmp_cd='6' and op_hn='2014138586' and op_vt_date='2015-07-01' and op_asgn_date='2015-07-01' and op_asgn_no=13;
update PBT_OPD_ICD10H set op_vt_no=14 where pb_cmp_cd='6' and op_hn='2008203882' and op_vt_date='2015-07-01' and op_asgn_date='2015-07-01' and op_asgn_no=14;


update PBT_OPD_ICD10H set op_vt_no=1 where pb_cmp_cd='6' and op_hn='2008206125' and op_vt_date='2015-07-02' and op_asgn_date='2015-07-02' and op_asgn_no=1;
update PBT_OPD_ICD10H set op_vt_no=2 where pb_cmp_cd='6' and op_hn='2008203239' and op_vt_date='2015-07-02' and op_asgn_date='2015-07-02' and op_asgn_no=2;
update PBT_OPD_ICD10H set op_vt_no=3 where pb_cmp_cd='6' and op_hn='2008209169' and op_vt_date='2015-07-02' and op_asgn_date='2015-07-02' and op_asgn_no=3;
update PBT_OPD_ICD10H set op_vt_no=4 where pb_cmp_cd='6' and op_hn='2008198309' and op_vt_date='2015-07-02' and op_asgn_date='2015-07-02' and op_asgn_no=4;
update PBT_OPD_ICD10H set op_vt_no=5 where pb_cmp_cd='6' and op_hn='2009024215' and op_vt_date='2015-07-02' and op_asgn_date='2015-07-02' and op_asgn_no=5;
update PBT_OPD_ICD10H set op_vt_no=6 where pb_cmp_cd='6' and op_hn='2008201285' and op_vt_date='2015-07-02' and op_asgn_date='2015-07-02' and op_asgn_no=6;
update PBT_OPD_ICD10H set op_vt_no=7 where pb_cmp_cd='6' and op_hn='2008202182' and op_vt_date='2015-07-02' and op_asgn_date='2015-07-02' and op_asgn_no=7;
update PBT_OPD_ICD10H set op_vt_no=8 where pb_cmp_cd='6' and op_hn='2008200447' and op_vt_date='2015-07-02' and op_asgn_date='2015-07-02' and op_asgn_no=8;
update PBT_OPD_ICD10H set op_vt_no=9 where pb_cmp_cd='6' and op_hn='2009003381' and op_vt_date='2015-07-02' and op_asgn_date='2015-07-02' and op_asgn_no=9;
update PBT_OPD_ICD10H set op_vt_no=10 where pb_cmp_cd='6' and op_hn='2009030688' and op_vt_date='2015-07-02' and op_asgn_date='2015-07-02' and op_asgn_no=10;
update PBT_OPD_ICD10H set op_vt_no=11 where pb_cmp_cd='6' and op_hn='2008197805' and op_vt_date='2015-07-02' and op_asgn_date='2015-07-02' and op_asgn_no=11;
update PBT_OPD_ICD10H set op_vt_no=12 where pb_cmp_cd='6' and op_hn='2008205604' and op_vt_date='2015-07-02' and op_asgn_date='2015-07-02' and op_asgn_no=12;
update PBT_OPD_ICD10H set op_vt_no=13 where pb_cmp_cd='6' and op_hn='2012066000' and op_vt_date='2015-07-02' and op_asgn_date='2015-07-02' and op_asgn_no=13;
update PBT_OPD_ICD10H set op_vt_no=14 where pb_cmp_cd='6' and op_hn='2008208907' and op_vt_date='2015-07-02' and op_asgn_date='2015-07-02' and op_asgn_no=14;
update PBT_OPD_ICD10H set op_vt_no=15 where pb_cmp_cd='6' and op_hn='2015060870' and op_vt_date='2015-07-02' and op_asgn_date='2015-07-02' and op_asgn_no=15;
update PBT_OPD_ICD10H set op_vt_no=16 where pb_cmp_cd='6' and op_hn='2008199083' and op_vt_date='2015-07-02' and op_asgn_date='2015-07-02' and op_asgn_no=16;
update PBT_OPD_ICD10H set op_vt_no=17 where pb_cmp_cd='6' and op_hn='2009002166' and op_vt_date='2015-07-02' and op_asgn_date='2015-07-02' and op_asgn_no=17;
update PBT_OPD_ICD10H set op_vt_no=18 where pb_cmp_cd='6' and op_hn='2008208678' and op_vt_date='2015-07-02' and op_asgn_date='2015-07-02' and op_asgn_no=18;
update PBT_OPD_ICD10H set op_vt_no=19 where pb_cmp_cd='6' and op_hn='2009042823' and op_vt_date='2015-07-02' and op_asgn_date='2015-07-02' and op_asgn_no=19;
update PBT_OPD_ICD10H set op_vt_no=20 where pb_cmp_cd='6' and op_hn='2008201377' and op_vt_date='2015-07-02' and op_asgn_date='2015-07-02' and op_asgn_no=20;
update PBT_OPD_ICD10H set op_vt_no=21 where pb_cmp_cd='6' and op_hn='2008198446' and op_vt_date='2015-07-02' and op_asgn_date='2015-07-02' and op_asgn_no=21;
update PBT_OPD_ICD10H set op_vt_no=22 where pb_cmp_cd='6' and op_hn='2011026063' and op_vt_date='2015-07-02' and op_asgn_date='2015-07-02' and op_asgn_no=22;
update PBT_OPD_ICD10H set op_vt_no=1 where pb_cmp_cd='6' and op_hn='2008199878' and op_vt_date='2015-07-03' and op_asgn_date='2015-07-03' and op_asgn_no=1;
update PBT_OPD_ICD10H set op_vt_no=2 where pb_cmp_cd='6' and op_hn='2008201414' and op_vt_date='2015-07-03' and op_asgn_date='2015-07-03' and op_asgn_no=2;
update PBT_OPD_ICD10H set op_vt_no=3 where pb_cmp_cd='6' and op_hn='2008205665' and op_vt_date='2015-07-03' and op_asgn_date='2015-07-03' and op_asgn_no=3;
update PBT_OPD_ICD10H set op_vt_no=4 where pb_cmp_cd='6' and op_hn='2008197764' and op_vt_date='2015-07-03' and op_asgn_date='2015-07-03' and op_asgn_no=4;
update PBT_OPD_ICD10H set op_vt_no=5 where pb_cmp_cd='6' and op_hn='2015017916' and op_vt_date='2015-07-03' and op_asgn_date='2015-07-03' and op_asgn_no=5;
update PBT_OPD_ICD10H set op_vt_no=6 where pb_cmp_cd='6' and op_hn='2008205978' and op_vt_date='2015-07-03' and op_asgn_date='2015-07-03' and op_asgn_no=6;
update PBT_OPD_ICD10H set op_vt_no=7 where pb_cmp_cd='6' and op_hn='2008210345' and op_vt_date='2015-07-03' and op_asgn_date='2015-07-03' and op_asgn_no=7;
update PBT_OPD_ICD10H set op_vt_no=8 where pb_cmp_cd='6' and op_hn='2015055398' and op_vt_date='2015-07-03' and op_asgn_date='2015-07-03' and op_asgn_no=8;
update PBT_OPD_ICD10H set op_vt_no=9 where pb_cmp_cd='6' and op_hn='2008208975' and op_vt_date='2015-07-03' and op_asgn_date='2015-07-03' and op_asgn_no=9;
update PBT_OPD_ICD10H set op_vt_no=10 where pb_cmp_cd='6' and op_hn='2008208487' and op_vt_date='2015-07-03' and op_asgn_date='2015-07-03' and op_asgn_no=10;
update PBT_OPD_ICD10H set op_vt_no=11 where pb_cmp_cd='6' and op_hn='2008198584' and op_vt_date='2015-07-03' and op_asgn_date='2015-07-03' and op_asgn_no=11;
update PBT_OPD_ICD10H set op_vt_no=12 where pb_cmp_cd='6' and op_hn='2008197844' and op_vt_date='2015-07-03' and op_asgn_date='2015-07-03' and op_asgn_no=12;
update PBT_OPD_ICD10H set op_vt_no=13 where pb_cmp_cd='6' and op_hn='2008207978' and op_vt_date='2015-07-03' and op_asgn_date='2015-07-03' and op_asgn_no=13;
update PBT_OPD_ICD10H set op_vt_no=14 where pb_cmp_cd='6' and op_hn='2008201676' and op_vt_date='2015-07-03' and op_asgn_date='2015-07-03' and op_asgn_no=14;
update PBT_OPD_ICD10H set op_vt_no=15 where pb_cmp_cd='6' and op_hn='2008200744' and op_vt_date='2015-07-03' and op_asgn_date='2015-07-03' and op_asgn_no=15;
update PBT_OPD_ICD10H set op_vt_no=16 where pb_cmp_cd='6' and op_hn='2012013089' and op_vt_date='2015-07-03' and op_asgn_date='2015-07-03' and op_asgn_no=16;
update PBT_OPD_ICD10H set op_vt_no=17 where pb_cmp_cd='6' and op_hn='2008201564' and op_vt_date='2015-07-03' and op_asgn_date='2015-07-03' and op_asgn_no=17;
update PBT_OPD_ICD10H set op_vt_no=18 where pb_cmp_cd='6' and op_hn='2008198935' and op_vt_date='2015-07-03' and op_asgn_date='2015-07-03' and op_asgn_no=18;
update PBT_OPD_ICD10H set op_vt_no=19 where pb_cmp_cd='6' and op_hn='2008198934' and op_vt_date='2015-07-03' and op_asgn_date='2015-07-03' and op_asgn_no=19;
update PBT_OPD_ICD10H set op_vt_no=20 where pb_cmp_cd='6' and op_hn='2013093346' and op_vt_date='2015-07-03' and op_asgn_date='2015-07-03' and op_asgn_no=20;
update PBT_OPD_ICD10H set op_vt_no=21 where pb_cmp_cd='6' and op_hn='2008206361' and op_vt_date='2015-07-03' and op_asgn_date='2015-07-03' and op_asgn_no=21;
update PBT_OPD_ICD10H set op_vt_no=22 where pb_cmp_cd='6' and op_hn='2008209519' and op_vt_date='2015-07-03' and op_asgn_date='2015-07-03' and op_asgn_no=22;
update PBT_OPD_ICD10H set op_vt_no=23 where pb_cmp_cd='6' and op_hn='2008203795' and op_vt_date='2015-07-03' and op_asgn_date='2015-07-03' and op_asgn_no=23;
update PBT_OPD_ICD10H set op_vt_no=24 where pb_cmp_cd='6' and op_hn='2008204640' and op_vt_date='2015-07-03' and op_asgn_date='2015-07-03' and op_asgn_no=24;
update PBT_OPD_ICD10H set op_vt_no=25 where pb_cmp_cd='6' and op_hn='2008197950' and op_vt_date='2015-07-03' and op_asgn_date='2015-07-03' and op_asgn_no=25;
update PBT_OPD_ICD10H set op_vt_no=26 where pb_cmp_cd='6' and op_hn='2008197950' and op_vt_date='2015-07-03' and op_asgn_date='2015-07-03' and op_asgn_no=26;
update PBT_OPD_ICD10H set op_vt_no=27 where pb_cmp_cd='6' and op_hn='2008209519' and op_vt_date='2015-07-03' and op_asgn_date='2015-07-03' and op_asgn_no=27;
update PBT_OPD_ICD10H set op_vt_no=1 where pb_cmp_cd='6' and op_hn='2008203456' and op_vt_date='2015-07-05' and op_asgn_date='2015-07-05' and op_asgn_no=1;
update PBT_OPD_ICD10H set op_vt_no=2 where pb_cmp_cd='6' and op_hn='2008200813' and op_vt_date='2015-07-05' and op_asgn_date='2015-07-05' and op_asgn_no=2;
update PBT_OPD_ICD10H set op_vt_no=1 where pb_cmp_cd='6' and op_hn='2008202943' and op_vt_date='2015-07-06' and op_asgn_date='2015-07-06' and op_asgn_no=1;
update PBT_OPD_ICD10H set op_vt_no=2 where pb_cmp_cd='6' and op_hn='2008198826' and op_vt_date='2015-07-06' and op_asgn_date='2015-07-06' and op_asgn_no=2;
update PBT_OPD_ICD10H set op_vt_no=3 where pb_cmp_cd='6' and op_hn='2008205323' and op_vt_date='2015-07-06' and op_asgn_date='2015-07-06' and op_asgn_no=3;
update PBT_OPD_ICD10H set op_vt_no=4 where pb_cmp_cd='6' and op_hn='2008209051' and op_vt_date='2015-07-06' and op_asgn_date='2015-07-06' and op_asgn_no=4;
update PBT_OPD_ICD10H set op_vt_no=5 where pb_cmp_cd='6' and op_hn='2008199913' and op_vt_date='2015-07-06' and op_asgn_date='2015-07-06' and op_asgn_no=5;
update PBT_OPD_ICD10H set op_vt_no=6 where pb_cmp_cd='6' and op_hn='2015061681' and op_vt_date='2015-07-06' and op_asgn_date='2015-07-06' and op_asgn_no=6;
update PBT_OPD_ICD10H set op_vt_no=7 where pb_cmp_cd='6' and op_hn='2008202163' and op_vt_date='2015-07-06' and op_asgn_date='2015-07-06' and op_asgn_no=7;
update PBT_OPD_ICD10H set op_vt_no=8 where pb_cmp_cd='6' and op_hn='2008200813' and op_vt_date='2015-07-06' and op_asgn_date='2015-07-06' and op_asgn_no=8;
update PBT_OPD_ICD10H set op_vt_no=9 where pb_cmp_cd='6' and op_hn='2008209745' and op_vt_date='2015-07-06' and op_asgn_date='2015-07-06' and op_asgn_no=9;
update PBT_OPD_ICD10H set op_vt_no=10 where pb_cmp_cd='6' and op_hn='2008198826' and op_vt_date='2015-07-06' and op_asgn_date='2015-07-06' and op_asgn_no=10;
update PBT_OPD_ICD10H set op_vt_no=11 where pb_cmp_cd='6' and op_hn='2008202943' and op_vt_date='2015-07-06' and op_asgn_date='2015-07-06' and op_asgn_no=11;
update PBT_OPD_ICD10H set op_vt_no=12 where pb_cmp_cd='6' and op_hn='2008209051' and op_vt_date='2015-07-06' and op_asgn_date='2015-07-06' and op_asgn_no=12;
update PBT_OPD_ICD10H set op_vt_no=13 where pb_cmp_cd='6' and op_hn='2008205323' and op_vt_date='2015-07-06' and op_asgn_date='2015-07-06' and op_asgn_no=13;
update PBT_OPD_ICD10H set op_vt_no=1 where pb_cmp_cd='6' and op_hn='2008197600' and op_vt_date='2015-07-07' and op_asgn_date='2015-07-07' and op_asgn_no=1;
update PBT_OPD_ICD10H set op_vt_no=2 where pb_cmp_cd='6' and op_hn='2008201016' and op_vt_date='2015-07-07' and op_asgn_date='2015-07-07' and op_asgn_no=2;
update PBT_OPD_ICD10H set op_vt_no=3 where pb_cmp_cd='6' and op_hn='2008199266' and op_vt_date='2015-07-07' and op_asgn_date='2015-07-07' and op_asgn_no=3;
update PBT_OPD_ICD10H set op_vt_no=4 where pb_cmp_cd='6' and op_hn='2008199266' and op_vt_date='2015-07-07' and op_asgn_date='2015-07-07' and op_asgn_no=4;
update PBT_OPD_ICD10H set op_vt_no=5 where pb_cmp_cd='6' and op_hn='2008199266' and op_vt_date='2015-07-07' and op_asgn_date='2015-07-07' and op_asgn_no=5;
update PBT_OPD_ICD10H set op_vt_no=6 where pb_cmp_cd='6' and op_hn='2008203316' and op_vt_date='2015-07-07' and op_asgn_date='2015-07-07' and op_asgn_no=6;
update PBT_OPD_ICD10H set op_vt_no=7 where pb_cmp_cd='6' and op_hn='2015062129' and op_vt_date='2015-07-07' and op_asgn_date='2015-07-07' and op_asgn_no=7;
update PBT_OPD_ICD10H set op_vt_no=8 where pb_cmp_cd='6' and op_hn='2008209051' and op_vt_date='2015-07-07' and op_asgn_date='2015-07-07' and op_asgn_no=8;
update PBT_OPD_ICD10H set op_vt_no=1 where pb_cmp_cd='6' and op_hn='2008206466' and op_vt_date='2015-07-08' and op_asgn_date='2015-07-08' and op_asgn_no=1;
update PBT_OPD_ICD10H set op_vt_no=2 where pb_cmp_cd='6' and op_hn='2008203357' and op_vt_date='2015-07-08' and op_asgn_date='2015-07-08' and op_asgn_no=2;
update PBT_OPD_ICD10H set op_vt_no=3 where pb_cmp_cd='6' and op_hn='2008198896' and op_vt_date='2015-07-08' and op_asgn_date='2015-07-08' and op_asgn_no=3;
update PBT_OPD_ICD10H set op_vt_no=4 where pb_cmp_cd='6' and op_hn='2008202570' and op_vt_date='2015-07-08' and op_asgn_date='2015-07-08' and op_asgn_no=4;
update PBT_OPD_ICD10H set op_vt_no=5 where pb_cmp_cd='6' and op_hn='2008200000' and op_vt_date='2015-07-08' and op_asgn_date='2015-07-08' and op_asgn_no=5;
update PBT_OPD_ICD10H set op_vt_no=6 where pb_cmp_cd='6' and op_hn='2008200154' and op_vt_date='2015-07-08' and op_asgn_date='2015-07-08' and op_asgn_no=6;
update PBT_OPD_ICD10H set op_vt_no=7 where pb_cmp_cd='6' and op_hn='2008197483' and op_vt_date='2015-07-08' and op_asgn_date='2015-07-08' and op_asgn_no=7;
update PBT_OPD_ICD10H set op_vt_no=8 where pb_cmp_cd='6' and op_hn='2008209829' and op_vt_date='2015-07-08' and op_asgn_date='2015-07-08' and op_asgn_no=8;
update PBT_OPD_ICD10H set op_vt_no=9 where pb_cmp_cd='6' and op_hn='2010036842' and op_vt_date='2015-07-08' and op_asgn_date='2015-07-08' and op_asgn_no=9;
update PBT_OPD_ICD10H set op_vt_no=10 where pb_cmp_cd='6' and op_hn='2010012884' and op_vt_date='2015-07-08' and op_asgn_date='2015-07-08' and op_asgn_no=10;
update PBT_OPD_ICD10H set op_vt_no=11 where pb_cmp_cd='6' and op_hn='2008202184' and op_vt_date='2015-07-08' and op_asgn_date='2015-07-08' and op_asgn_no=11;
update PBT_OPD_ICD10H set op_vt_no=12 where pb_cmp_cd='6' and op_hn='2008199878' and op_vt_date='2015-07-08' and op_asgn_date='2015-07-08' and op_asgn_no=12;
update PBT_OPD_ICD10H set op_vt_no=13 where pb_cmp_cd='6' and op_hn='2015062279' and op_vt_date='2015-07-08' and op_asgn_date='2015-07-08' and op_asgn_no=13;
update PBT_OPD_ICD10H set op_vt_no=14 where pb_cmp_cd='6' and op_hn='2008198934' and op_vt_date='2015-07-08' and op_asgn_date='2015-07-08' and op_asgn_no=14;
update PBT_OPD_ICD10H set op_vt_no=15 where pb_cmp_cd='6' and op_hn='2008210624' and op_vt_date='2015-07-08' and op_asgn_date='2015-07-08' and op_asgn_no=15;
update PBT_OPD_ICD10H set op_vt_no=16 where pb_cmp_cd='6' and op_hn='2008198455' and op_vt_date='2015-07-08' and op_asgn_date='2015-07-08' and op_asgn_no=16;
update PBT_OPD_ICD10H set op_vt_no=17 where pb_cmp_cd='6' and op_hn='2010012884' and op_vt_date='2015-07-08' and op_asgn_date='2015-07-08' and op_asgn_no=17;
update PBT_OPD_ICD10H set op_vt_no=18 where pb_cmp_cd='6' and op_hn='2008201699' and op_vt_date='2015-07-08' and op_asgn_date='2015-07-08' and op_asgn_no=18;
update PBT_OPD_ICD10H set op_vt_no=19 where pb_cmp_cd='6' and op_hn='2008208756' and op_vt_date='2015-07-08' and op_asgn_date='2015-07-08' and op_asgn_no=19;
update PBT_OPD_ICD10H set op_vt_no=20 where pb_cmp_cd='6' and op_hn='2008200060' and op_vt_date='2015-07-08' and op_asgn_date='2015-07-08' and op_asgn_no=20;
update PBT_OPD_ICD10H set op_vt_no=21 where pb_cmp_cd='6' and op_hn='2008198957' and op_vt_date='2015-07-08' and op_asgn_date='2015-07-08' and op_asgn_no=21;
update PBT_OPD_ICD10H set op_vt_no=22 where pb_cmp_cd='6' and op_hn='2013017605' and op_vt_date='2015-07-08' and op_asgn_date='2015-07-08' and op_asgn_no=22;
update PBT_OPD_ICD10H set op_vt_no=23 where pb_cmp_cd='6' and op_hn='2008207377' and op_vt_date='2015-07-08' and op_asgn_date='2015-07-08' and op_asgn_no=23;
update PBT_OPD_ICD10H set op_vt_no=24 where pb_cmp_cd='6' and op_hn='2008205029' and op_vt_date='2015-07-08' and op_asgn_date='2015-07-08' and op_asgn_no=24;
update PBT_OPD_ICD10H set op_vt_no=25 where pb_cmp_cd='6' and op_hn='2008198793' and op_vt_date='2015-07-08' and op_asgn_date='2015-07-08' and op_asgn_no=25;
update PBT_OPD_ICD10H set op_vt_no=26 where pb_cmp_cd='6' and op_hn='2008197805' and op_vt_date='2015-07-08' and op_asgn_date='2015-07-08' and op_asgn_no=26;
update PBT_OPD_ICD10H set op_vt_no=27 where pb_cmp_cd='6' and op_hn='2008201563' and op_vt_date='2015-07-08' and op_asgn_date='2015-07-08' and op_asgn_no=27;
update PBT_OPD_ICD10H set op_vt_no=28 where pb_cmp_cd='6' and op_hn='2008198793' and op_vt_date='2015-07-08' and op_asgn_date='2015-07-08' and op_asgn_no=28;
update PBT_OPD_ICD10H set op_vt_no=29 where pb_cmp_cd='6' and op_hn='2008198793' and op_vt_date='2015-07-08' and op_asgn_date='2015-07-08' and op_asgn_no=29;
update PBT_OPD_ICD10H set op_vt_no=1 where pb_cmp_cd='6' and op_hn='2008201016' and op_vt_date='2015-07-09' and op_asgn_date='2015-07-09' and op_asgn_no=1;
update PBT_OPD_ICD10H set op_vt_no=2 where pb_cmp_cd='6' and op_hn='2008207247' and op_vt_date='2015-07-09' and op_asgn_date='2015-07-09' and op_asgn_no=2;
update PBT_OPD_ICD10H set op_vt_no=3 where pb_cmp_cd='6' and op_hn='2012105415' and op_vt_date='2015-07-09' and op_asgn_date='2015-07-09' and op_asgn_no=3;
update PBT_OPD_ICD10H set op_vt_no=4 where pb_cmp_cd='6' and op_hn='2008197600' and op_vt_date='2015-07-09' and op_asgn_date='2015-07-09' and op_asgn_no=4;
update PBT_OPD_ICD10H set op_vt_no=5 where pb_cmp_cd='6' and op_hn='2009020574' and op_vt_date='2015-07-09' and op_asgn_date='2015-07-09' and op_asgn_no=5;
update PBT_OPD_ICD10H set op_vt_no=6 where pb_cmp_cd='6' and op_hn='2008199852' and op_vt_date='2015-07-09' and op_asgn_date='2015-07-09' and op_asgn_no=6;
update PBT_OPD_ICD10H set op_vt_no=7 where pb_cmp_cd='6' and op_hn='2011032620' and op_vt_date='2015-07-09' and op_asgn_date='2015-07-09' and op_asgn_no=7;
update PBT_OPD_ICD10H set op_vt_no=8 where pb_cmp_cd='6' and op_hn='2008205604' and op_vt_date='2015-07-09' and op_asgn_date='2015-07-09' and op_asgn_no=8;
update PBT_OPD_ICD10H set op_vt_no=9 where pb_cmp_cd='6' and op_hn='2008201755' and op_vt_date='2015-07-09' and op_asgn_date='2015-07-09' and op_asgn_no=9;
update PBT_OPD_ICD10H set op_vt_no=10 where pb_cmp_cd='6' and op_hn='2008198545' and op_vt_date='2015-07-09' and op_asgn_date='2015-07-09' and op_asgn_no=10;
update PBT_OPD_ICD10H set op_vt_no=11 where pb_cmp_cd='6' and op_hn='2010018705' and op_vt_date='2015-07-09' and op_asgn_date='2015-07-09' and op_asgn_no=11;
update PBT_OPD_ICD10H set op_vt_no=12 where pb_cmp_cd='6' and op_hn='2015062545' and op_vt_date='2015-07-09' and op_asgn_date='2015-07-09' and op_asgn_no=12;
update PBT_OPD_ICD10H set op_vt_no=13 where pb_cmp_cd='6' and op_hn='2010006449' and op_vt_date='2015-07-09' and op_asgn_date='2015-07-09' and op_asgn_no=13;
update PBT_OPD_ICD10H set op_vt_no=14 where pb_cmp_cd='6' and op_hn='2012027204' and op_vt_date='2015-07-09' and op_asgn_date='2015-07-09' and op_asgn_no=14;
update PBT_OPD_ICD10H set op_vt_no=15 where pb_cmp_cd='6' and op_hn='2015062664' and op_vt_date='2015-07-09' and op_asgn_date='2015-07-09' and op_asgn_no=15;
update PBT_OPD_ICD10H set op_vt_no=16 where pb_cmp_cd='6' and op_hn='2010066791' and op_vt_date='2015-07-09' and op_asgn_date='2015-07-09' and op_asgn_no=16;
update PBT_OPD_ICD10H set op_vt_no=17 where pb_cmp_cd='6' and op_hn='2008199376' and op_vt_date='2015-07-09' and op_asgn_date='2015-07-09' and op_asgn_no=17;
update PBT_OPD_ICD10H set op_vt_no=18 where pb_cmp_cd='6' and op_hn='2008208443' and op_vt_date='2015-07-09' and op_asgn_date='2015-07-09' and op_asgn_no=18;
update PBT_OPD_ICD10H set op_vt_no=19 where pb_cmp_cd='6' and op_hn='2008210552' and op_vt_date='2015-07-09' and op_asgn_date='2015-07-09' and op_asgn_no=19;
update PBT_OPD_ICD10H set op_vt_no=20 where pb_cmp_cd='6' and op_hn='2008204490' and op_vt_date='2015-07-09' and op_asgn_date='2015-07-09' and op_asgn_no=20;
update PBT_OPD_ICD10H set op_vt_no=21 where pb_cmp_cd='6' and op_hn='2008208495' and op_vt_date='2015-07-09' and op_asgn_date='2015-07-09' and op_asgn_no=21;
update PBT_OPD_ICD10H set op_vt_no=22 where pb_cmp_cd='6' and op_hn='2008204172' and op_vt_date='2015-07-09' and op_asgn_date='2015-07-09' and op_asgn_no=22;
update PBT_OPD_ICD10H set op_vt_no=23 where pb_cmp_cd='6' and op_hn='2008205029' and op_vt_date='2015-07-09' and op_asgn_date='2015-07-09' and op_asgn_no=23;
update PBT_OPD_ICD10H set op_vt_no=24 where pb_cmp_cd='6' and op_hn='2008197952' and op_vt_date='2015-07-09' and op_asgn_date='2015-07-09' and op_asgn_no=24;
update PBT_OPD_ICD10H set op_vt_no=25 where pb_cmp_cd='6' and op_hn='2015062766' and op_vt_date='2015-07-09' and op_asgn_date='2015-07-09' and op_asgn_no=25;
update PBT_OPD_ICD10H set op_vt_no=26 where pb_cmp_cd='6' and op_hn='2015062771' and op_vt_date='2015-07-09' and op_asgn_date='2015-07-09' and op_asgn_no=26;
update PBT_OPD_ICD10H set op_vt_no=27 where pb_cmp_cd='6' and op_hn='2008204842' and op_vt_date='2015-07-09' and op_asgn_date='2015-07-09' and op_asgn_no=27;
update PBT_OPD_ICD10H set op_vt_no=1 where pb_cmp_cd='6' and op_hn='2015062893' and op_vt_date='2015-07-10' and op_asgn_date='2015-07-10' and op_asgn_no=1;
update PBT_OPD_ICD10H set op_vt_no=2 where pb_cmp_cd='6' and op_hn='2015063274' and op_vt_date='2015-07-10' and op_asgn_date='2015-07-10' and op_asgn_no=2;
update PBT_OPD_ICD10H set op_vt_no=3 where pb_cmp_cd='6' and op_hn='2009047227' and op_vt_date='2015-07-10' and op_asgn_date='2015-07-10' and op_asgn_no=3;
update PBT_OPD_ICD10H set op_vt_no=4 where pb_cmp_cd='6' and op_hn='2015063286' and op_vt_date='2015-07-10' and op_asgn_date='2015-07-10' and op_asgn_no=4;
update PBT_OPD_ICD10H set op_vt_no=1 where pb_cmp_cd='6' and op_hn='2015064194' and op_vt_date='2015-07-11' and op_asgn_date='2015-07-11' and op_asgn_no=1;
update PBT_OPD_ICD10H set op_vt_no=2 where pb_cmp_cd='6' and op_hn='2015064194' and op_vt_date='2015-07-11' and op_asgn_date='2015-07-11' and op_asgn_no=2;
update PBT_OPD_ICD10H set op_vt_no=1 where pb_cmp_cd='6' and op_hn='2009001224' and op_vt_date='2015-07-14' and op_asgn_date='2015-07-14' and op_asgn_no=1;
update PBT_OPD_ICD10H set op_vt_no=2 where pb_cmp_cd='6' and op_hn='2008210319' and op_vt_date='2015-07-14' and op_asgn_date='2015-07-14' and op_asgn_no=2;
update PBT_OPD_ICD10H set op_vt_no=3 where pb_cmp_cd='6' and op_hn='2014084494' and op_vt_date='2015-07-14' and op_asgn_date='2015-07-14' and op_asgn_no=3;
update PBT_OPD_ICD10H set op_vt_no=4 where pb_cmp_cd='6' and op_hn='2008200172' and op_vt_date='2015-07-14' and op_asgn_date='2015-07-14' and op_asgn_no=4;
update PBT_OPD_ICD10H set op_vt_no=5 where pb_cmp_cd='6' and op_hn='2008198096' and op_vt_date='2015-07-14' and op_asgn_date='2015-07-14' and op_asgn_no=5;
update PBT_OPD_ICD10H set op_vt_no=6 where pb_cmp_cd='6' and op_hn='2008201094' and op_vt_date='2015-07-14' and op_asgn_date='2015-07-14' and op_asgn_no=6;
update PBT_OPD_ICD10H set op_vt_no=7 where pb_cmp_cd='6' and op_hn='2008200048' and op_vt_date='2015-07-14' and op_asgn_date='2015-07-14' and op_asgn_no=7;
update PBT_OPD_ICD10H set op_vt_no=8 where pb_cmp_cd='6' and op_hn='2008210319' and op_vt_date='2015-07-14' and op_asgn_date='2015-07-14' and op_asgn_no=8;
update PBT_OPD_ICD10H set op_vt_no=9 where pb_cmp_cd='6' and op_hn='2008201094' and op_vt_date='2015-07-14' and op_asgn_date='2015-07-14' and op_asgn_no=9;
update PBT_OPD_ICD10H set op_vt_no=10 where pb_cmp_cd='6' and op_hn='2015065080' and op_vt_date='2015-07-14' and op_asgn_date='2015-07-14' and op_asgn_no=10;
update PBT_OPD_ICD10H set op_vt_no=11 where pb_cmp_cd='6' and op_hn='2008200374' and op_vt_date='2015-07-14' and op_asgn_date='2015-07-14' and op_asgn_no=11;
update PBT_OPD_ICD10H set op_vt_no=1 where pb_cmp_cd='6' and op_hn='2008210117' and op_vt_date='2015-07-15' and op_asgn_date='2015-07-15' and op_asgn_no=1;
update PBT_OPD_ICD10H set op_vt_no=2 where pb_cmp_cd='6' and op_hn='2008199660' and op_vt_date='2015-07-15' and op_asgn_date='2015-07-15' and op_asgn_no=2;
update PBT_OPD_ICD10H set op_vt_no=3 where pb_cmp_cd='6' and op_hn='2008205771' and op_vt_date='2015-07-15' and op_asgn_date='2015-07-15' and op_asgn_no=3;
update PBT_OPD_ICD10H set op_vt_no=4 where pb_cmp_cd='6' and op_hn='2014088465' and op_vt_date='2015-07-15' and op_asgn_date='2015-07-15' and op_asgn_no=4;
update PBT_OPD_ICD10H set op_vt_no=5 where pb_cmp_cd='6' and op_hn='2008198273' and op_vt_date='2015-07-15' and op_asgn_date='2015-07-15' and op_asgn_no=5;
update PBT_OPD_ICD10H set op_vt_no=6 where pb_cmp_cd='6' and op_hn='2008200768' and op_vt_date='2015-07-15' and op_asgn_date='2015-07-15' and op_asgn_no=6;
update PBT_OPD_ICD10H set op_vt_no=7 where pb_cmp_cd='6' and op_hn='2008201186' and op_vt_date='2015-07-15' and op_asgn_date='2015-07-15' and op_asgn_no=7;
update PBT_OPD_ICD10H set op_vt_no=8 where pb_cmp_cd='6' and op_hn='2008208415' and op_vt_date='2015-07-15' and op_asgn_date='2015-07-15' and op_asgn_no=8;
update PBT_OPD_ICD10H set op_vt_no=9 where pb_cmp_cd='6' and op_hn='2008203904' and op_vt_date='2015-07-15' and op_asgn_date='2015-07-15' and op_asgn_no=9;
update PBT_OPD_ICD10H set op_vt_no=10 where pb_cmp_cd='6' and op_hn='2011003041' and op_vt_date='2015-07-15' and op_asgn_date='2015-07-15' and op_asgn_no=10;
update PBT_OPD_ICD10H set op_vt_no=11 where pb_cmp_cd='6' and op_hn='2008197793' and op_vt_date='2015-07-15' and op_asgn_date='2015-07-15' and op_asgn_no=11;
update PBT_OPD_ICD10H set op_vt_no=12 where pb_cmp_cd='6' and op_hn='2008198466' and op_vt_date='2015-07-15' and op_asgn_date='2015-07-15' and op_asgn_no=12;
update PBT_OPD_ICD10H set op_vt_no=13 where pb_cmp_cd='6' and op_hn='2008210117' and op_vt_date='2015-07-15' and op_asgn_date='2015-07-15' and op_asgn_no=13;
update PBT_OPD_ICD10H set op_vt_no=14 where pb_cmp_cd='6' and op_hn='2008199016' and op_vt_date='2015-07-15' and op_asgn_date='2015-07-15' and op_asgn_no=14;
update PBT_OPD_ICD10H set op_vt_no=15 where pb_cmp_cd='6' and op_hn='2010016996' and op_vt_date='2015-07-15' and op_asgn_date='2015-07-15' and op_asgn_no=15;
update PBT_OPD_ICD10H set op_vt_no=16 where pb_cmp_cd='6' and op_hn='2008201073' and op_vt_date='2015-07-15' and op_asgn_date='2015-07-15' and op_asgn_no=16;
update PBT_OPD_ICD10H set op_vt_no=1 where pb_cmp_cd='6' and op_hn='2009001224' and op_vt_date='2015-07-16' and op_asgn_date='2015-07-16' and op_asgn_no=1;
update PBT_OPD_ICD10H set op_vt_no=2 where pb_cmp_cd='6' and op_hn='2008205299' and op_vt_date='2015-07-16' and op_asgn_date='2015-07-16' and op_asgn_no=2;
update PBT_OPD_ICD10H set op_vt_no=3 where pb_cmp_cd='6' and op_hn='2008210319' and op_vt_date='2015-07-16' and op_asgn_date='2015-07-16' and op_asgn_no=3;
update PBT_OPD_ICD10H set op_vt_no=4 where pb_cmp_cd='6' and op_hn='2008197813' and op_vt_date='2015-07-16' and op_asgn_date='2015-07-16' and op_asgn_no=4;
update PBT_OPD_ICD10H set op_vt_no=5 where pb_cmp_cd='6' and op_hn='2008198306' and op_vt_date='2015-07-16' and op_asgn_date='2015-07-16' and op_asgn_no=5;
update PBT_OPD_ICD10H set op_vt_no=6 where pb_cmp_cd='6' and op_hn='2012007717' and op_vt_date='2015-07-16' and op_asgn_date='2015-07-16' and op_asgn_no=6;
update PBT_OPD_ICD10H set op_vt_no=7 where pb_cmp_cd='6' and op_hn='2008205064' and op_vt_date='2015-07-16' and op_asgn_date='2015-07-16' and op_asgn_no=7;
update PBT_OPD_ICD10H set op_vt_no=8 where pb_cmp_cd='6' and op_hn='2008200172' and op_vt_date='2015-07-16' and op_asgn_date='2015-07-16' and op_asgn_no=8;
update PBT_OPD_ICD10H set op_vt_no=9 where pb_cmp_cd='6' and op_hn='2008200511' and op_vt_date='2015-07-16' and op_asgn_date='2015-07-16' and op_asgn_no=9;
update PBT_OPD_ICD10H set op_vt_no=10 where pb_cmp_cd='6' and op_hn='2008206345' and op_vt_date='2015-07-16' and op_asgn_date='2015-07-16' and op_asgn_no=10;
update PBT_OPD_ICD10H set op_vt_no=11 where pb_cmp_cd='6' and op_hn='2008199122' and op_vt_date='2015-07-16' and op_asgn_date='2015-07-16' and op_asgn_no=11;
update PBT_OPD_ICD10H set op_vt_no=12 where pb_cmp_cd='6' and op_hn='2011026993' and op_vt_date='2015-07-16' and op_asgn_date='2015-07-16' and op_asgn_no=12;
update PBT_OPD_ICD10H set op_vt_no=13 where pb_cmp_cd='6' and op_hn='2008197611' and op_vt_date='2015-07-16' and op_asgn_date='2015-07-16' and op_asgn_no=13;
update PBT_OPD_ICD10H set op_vt_no=14 where pb_cmp_cd='6' and op_hn='2012008475' and op_vt_date='2015-07-16' and op_asgn_date='2015-07-16' and op_asgn_no=14;
update PBT_OPD_ICD10H set op_vt_no=15 where pb_cmp_cd='6' and op_hn='2015012193' and op_vt_date='2015-07-16' and op_asgn_date='2015-07-16' and op_asgn_no=15;
update PBT_OPD_ICD10H set op_vt_no=16 where pb_cmp_cd='6' and op_hn='2008198814' and op_vt_date='2015-07-16' and op_asgn_date='2015-07-16' and op_asgn_no=16;
update PBT_OPD_ICD10H set op_vt_no=17 where pb_cmp_cd='6' and op_hn='2015051754' and op_vt_date='2015-07-16' and op_asgn_date='2015-07-16' and op_asgn_no=17;
update PBT_OPD_ICD10H set op_vt_no=18 where pb_cmp_cd='6' and op_hn='2008201699' and op_vt_date='2015-07-16' and op_asgn_date='2015-07-16' and op_asgn_no=18;
update PBT_OPD_ICD10H set op_vt_no=19 where pb_cmp_cd='6' and op_hn='2008201740' and op_vt_date='2015-07-16' and op_asgn_date='2015-07-16' and op_asgn_no=19;
update PBT_OPD_ICD10H set op_vt_no=20 where pb_cmp_cd='6' and op_hn='2014107276' and op_vt_date='2015-07-16' and op_asgn_date='2015-07-16' and op_asgn_no=20;
update PBT_OPD_ICD10H set op_vt_no=21 where pb_cmp_cd='6' and op_hn='2008199235' and op_vt_date='2015-07-16' and op_asgn_date='2015-07-16' and op_asgn_no=21;
update PBT_OPD_ICD10H set op_vt_no=22 where pb_cmp_cd='6' and op_hn='2008199317' and op_vt_date='2015-07-16' and op_asgn_date='2015-07-16' and op_asgn_no=22;
update PBT_OPD_ICD10H set op_vt_no=23 where pb_cmp_cd='6' and op_hn='2008201073' and op_vt_date='2015-07-16' and op_asgn_date='2015-07-16' and op_asgn_no=23;
update PBT_OPD_ICD10H set op_vt_no=24 where pb_cmp_cd='6' and op_hn='2014018954' and op_vt_date='2015-07-16' and op_asgn_date='2015-07-16' and op_asgn_no=24;
update PBT_OPD_ICD10H set op_vt_no=25 where pb_cmp_cd='6' and op_hn='2008197844' and op_vt_date='2015-07-16' and op_asgn_date='2015-07-16' and op_asgn_no=25;
update PBT_OPD_ICD10H set op_vt_no=26 where pb_cmp_cd='6' and op_hn='2008204612' and op_vt_date='2015-07-16' and op_asgn_date='2015-07-16' and op_asgn_no=26;
update PBT_OPD_ICD10H set op_vt_no=27 where pb_cmp_cd='6' and op_hn='2008200060' and op_vt_date='2015-07-16' and op_asgn_date='2015-07-16' and op_asgn_no=27;
update PBT_OPD_ICD10H set op_vt_no=28 where pb_cmp_cd='6' and op_hn='2008198934' and op_vt_date='2015-07-16' and op_asgn_date='2015-07-16' and op_asgn_no=28;
update PBT_OPD_ICD10H set op_vt_no=29 where pb_cmp_cd='6' and op_hn='2008200838' and op_vt_date='2015-07-16' and op_asgn_date='2015-07-16' and op_asgn_no=29;
update PBT_OPD_ICD10H set op_vt_no=30 where pb_cmp_cd='6' and op_hn='2008210624' and op_vt_date='2015-07-16' and op_asgn_date='2015-07-16' and op_asgn_no=30;
update PBT_OPD_ICD10H set op_vt_no=31 where pb_cmp_cd='6' and op_hn='2008202231' and op_vt_date='2015-07-16' and op_asgn_date='2015-07-16' and op_asgn_no=31;
update PBT_OPD_ICD10H set op_vt_no=32 where pb_cmp_cd='6' and op_hn='2008205029' and op_vt_date='2015-07-16' and op_asgn_date='2015-07-16' and op_asgn_no=32;
update PBT_OPD_ICD10H set op_vt_no=33 where pb_cmp_cd='6' and op_hn='2008209051' and op_vt_date='2015-07-16' and op_asgn_date='2015-07-16' and op_asgn_no=33;
update PBT_OPD_ICD10H set op_vt_no=34 where pb_cmp_cd='6' and op_hn='2008199664' and op_vt_date='2015-07-16' and op_asgn_date='2015-07-16' and op_asgn_no=34;
update PBT_OPD_ICD10H set op_vt_no=35 where pb_cmp_cd='6' and op_hn='2008201787' and op_vt_date='2015-07-16' and op_asgn_date='2015-07-16' and op_asgn_no=35;
update PBT_OPD_ICD10H set op_vt_no=36 where pb_cmp_cd='6' and op_hn='2008208756' and op_vt_date='2015-07-16' and op_asgn_date='2015-07-16' and op_asgn_no=36;
update PBT_OPD_ICD10H set op_vt_no=1 where pb_cmp_cd='6' and op_hn='2008204912' and op_vt_date='2015-07-17' and op_asgn_date='2015-07-17' and op_asgn_no=1;
update PBT_OPD_ICD10H set op_vt_no=1 where pb_cmp_cd='6' and op_hn='2008200497' and op_vt_date='2015-07-18' and op_asgn_date='2015-07-18' and op_asgn_no=1;
update PBT_OPD_ICD10H set op_vt_no=2 where pb_cmp_cd='6' and op_hn='2008203312' and op_vt_date='2015-07-18' and op_asgn_date='2015-07-18' and op_asgn_no=2;
update PBT_OPD_ICD10H set op_vt_no=3 where pb_cmp_cd='6' and op_hn='2008200497' and op_vt_date='2015-07-18' and op_asgn_date='2015-07-18' and op_asgn_no=3;
update PBT_OPD_ICD10H set op_vt_no=1 where pb_cmp_cd='6' and op_hn='2008206887' and op_vt_date='2015-07-20' and op_asgn_date='2015-07-20' and op_asgn_no=1;
update PBT_OPD_ICD10H set op_vt_no=2 where pb_cmp_cd='6' and op_hn='2008200374' and op_vt_date='2015-07-20' and op_asgn_date='2015-07-20' and op_asgn_no=2;
update PBT_OPD_ICD10H set op_vt_no=3 where pb_cmp_cd='6' and op_hn='2010016996' and op_vt_date='2015-07-20' and op_asgn_date='2015-07-20' and op_asgn_no=3;
update PBT_OPD_ICD10H set op_vt_no=4 where pb_cmp_cd='6' and op_hn='2008209081' and op_vt_date='2015-07-20' and op_asgn_date='2015-07-20' and op_asgn_no=4;
update PBT_OPD_ICD10H set op_vt_no=5 where pb_cmp_cd='6' and op_hn='2008201309' and op_vt_date='2015-07-20' and op_asgn_date='2015-07-20' and op_asgn_no=5;
update PBT_OPD_ICD10H set op_vt_no=6 where pb_cmp_cd='6' and op_hn='2012099998' and op_vt_date='2015-07-20' and op_asgn_date='2015-07-20' and op_asgn_no=6;
update PBT_OPD_ICD10H set op_vt_no=7 where pb_cmp_cd='6' and op_hn='2012066000' and op_vt_date='2015-07-20' and op_asgn_date='2015-07-20' and op_asgn_no=7;
update PBT_OPD_ICD10H set op_vt_no=8 where pb_cmp_cd='6' and op_hn='2008206887' and op_vt_date='2015-07-20' and op_asgn_date='2015-07-20' and op_asgn_no=8;
update PBT_OPD_ICD10H set op_vt_no=9 where pb_cmp_cd='6' and op_hn='2008206887' and op_vt_date='2015-07-20' and op_asgn_date='2015-07-20' and op_asgn_no=9;
update PBT_OPD_ICD10H set op_vt_no=10 where pb_cmp_cd='6' and op_hn='2012099998' and op_vt_date='2015-07-20' and op_asgn_date='2015-07-20' and op_asgn_no=10;
update PBT_OPD_ICD10H set op_vt_no=1 where pb_cmp_cd='6' and op_hn='2008197864' and op_vt_date='2015-07-21' and op_asgn_date='2015-07-21' and op_asgn_no=1;
update PBT_OPD_ICD10H set op_vt_no=2 where pb_cmp_cd='6' and op_hn='2015019821' and op_vt_date='2015-07-21' and op_asgn_date='2015-07-21' and op_asgn_no=2;
update PBT_OPD_ICD10H set op_vt_no=3 where pb_cmp_cd='6' and op_hn='2015069325' and op_vt_date='2015-07-21' and op_asgn_date='2015-07-21' and op_asgn_no=3;
update PBT_OPD_ICD10H set op_vt_no=4 where pb_cmp_cd='6' and op_hn='2015069326' and op_vt_date='2015-07-21' and op_asgn_date='2015-07-21' and op_asgn_no=4;
update PBT_OPD_ICD10H set op_vt_no=1 where pb_cmp_cd='6' and op_hn='2012024923' and op_vt_date='2015-07-22' and op_asgn_date='2015-07-22' and op_asgn_no=1;
update PBT_OPD_ICD10H set op_vt_no=2 where pb_cmp_cd='6' and op_hn='2008200228' and op_vt_date='2015-07-22' and op_asgn_date='2015-07-22' and op_asgn_no=2;
update PBT_OPD_ICD10H set op_vt_no=3 where pb_cmp_cd='6' and op_hn='2008200255' and op_vt_date='2015-07-22' and op_asgn_date='2015-07-22' and op_asgn_no=3;
update PBT_OPD_ICD10H set op_vt_no=4 where pb_cmp_cd='6' and op_hn='2008200172' and op_vt_date='2015-07-22' and op_asgn_date='2015-07-22' and op_asgn_no=4;
update PBT_OPD_ICD10H set op_vt_no=5 where pb_cmp_cd='6' and op_hn='2014030987' and op_vt_date='2015-07-22' and op_asgn_date='2015-07-22' and op_asgn_no=5;
update PBT_OPD_ICD10H set op_vt_no=6 where pb_cmp_cd='6' and op_hn='2011028954' and op_vt_date='2015-07-22' and op_asgn_date='2015-07-22' and op_asgn_no=6;
update PBT_OPD_ICD10H set op_vt_no=7 where pb_cmp_cd='6' and op_hn='2009025080' and op_vt_date='2015-07-22' and op_asgn_date='2015-07-22' and op_asgn_no=7;
update PBT_OPD_ICD10H set op_vt_no=8 where pb_cmp_cd='6' and op_hn='2008204373' and op_vt_date='2015-07-22' and op_asgn_date='2015-07-22' and op_asgn_no=8;
update PBT_OPD_ICD10H set op_vt_no=9 where pb_cmp_cd='6' and op_hn='2009017497' and op_vt_date='2015-07-22' and op_asgn_date='2015-07-22' and op_asgn_no=9;
update PBT_OPD_ICD10H set op_vt_no=10 where pb_cmp_cd='6' and op_hn='2014106308' and op_vt_date='2015-07-22' and op_asgn_date='2015-07-22' and op_asgn_no=10;
update PBT_OPD_ICD10H set op_vt_no=11 where pb_cmp_cd='6' and op_hn='2008200172' and op_vt_date='2015-07-22' and op_asgn_date='2015-07-22' and op_asgn_no=11;
update PBT_OPD_ICD10H set op_vt_no=12 where pb_cmp_cd='6' and op_hn='2008211456' and op_vt_date='2015-07-22' and op_asgn_date='2015-07-22' and op_asgn_no=12;
update PBT_OPD_ICD10H set op_vt_no=13 where pb_cmp_cd='6' and op_hn='2008198309' and op_vt_date='2015-07-22' and op_asgn_date='2015-07-22' and op_asgn_no=13;
update PBT_OPD_ICD10H set op_vt_no=14 where pb_cmp_cd='6' and op_hn='2008210203' and op_vt_date='2015-07-22' and op_asgn_date='2015-07-22' and op_asgn_no=14;
update PBT_OPD_ICD10H set op_vt_no=15 where pb_cmp_cd='6' and op_hn='2008207596' and op_vt_date='2015-07-22' and op_asgn_date='2015-07-22' and op_asgn_no=15;
update PBT_OPD_ICD10H set op_vt_no=16 where pb_cmp_cd='6' and op_hn='2008202184' and op_vt_date='2015-07-22' and op_asgn_date='2015-07-22' and op_asgn_no=16;
update PBT_OPD_ICD10H set op_vt_no=17 where pb_cmp_cd='6' and op_hn='2008198955' and op_vt_date='2015-07-22' and op_asgn_date='2015-07-22' and op_asgn_no=17;
update PBT_OPD_ICD10H set op_vt_no=18 where pb_cmp_cd='6' and op_hn='2008199226' and op_vt_date='2015-07-22' and op_asgn_date='2015-07-22' and op_asgn_no=18;
update PBT_OPD_ICD10H set op_vt_no=19 where pb_cmp_cd='6' and op_hn='2008313127' and op_vt_date='2015-07-22' and op_asgn_date='2015-07-22' and op_asgn_no=19;
update PBT_OPD_ICD10H set op_vt_no=20 where pb_cmp_cd='6' and op_hn='2008199572' and op_vt_date='2015-07-22' and op_asgn_date='2015-07-22' and op_asgn_no=20;
update PBT_OPD_ICD10H set op_vt_no=21 where pb_cmp_cd='6' and op_hn='2008200374' and op_vt_date='2015-07-22' and op_asgn_date='2015-07-22' and op_asgn_no=21;
update PBT_OPD_ICD10H set op_vt_no=22 where pb_cmp_cd='6' and op_hn='2008198797' and op_vt_date='2015-07-22' and op_asgn_date='2015-07-22' and op_asgn_no=22;
update PBT_OPD_ICD10H set op_vt_no=23 where pb_cmp_cd='6' and op_hn='2008198826' and op_vt_date='2015-07-22' and op_asgn_date='2015-07-22' and op_asgn_no=23;
update PBT_OPD_ICD10H set op_vt_no=24 where pb_cmp_cd='6' and op_hn='2008205665' and op_vt_date='2015-07-22' and op_asgn_date='2015-07-22' and op_asgn_no=24;
update PBT_OPD_ICD10H set op_vt_no=25 where pb_cmp_cd='6' and op_hn='2008199486' and op_vt_date='2015-07-22' and op_asgn_date='2015-07-22' and op_asgn_no=25;
update PBT_OPD_ICD10H set op_vt_no=1 where pb_cmp_cd='6' and op_hn='2008201605' and op_vt_date='2015-07-23' and op_asgn_date='2015-07-23' and op_asgn_no=1;
update PBT_OPD_ICD10H set op_vt_no=2 where pb_cmp_cd='6' and op_hn='2008201081' and op_vt_date='2015-07-23' and op_asgn_date='2015-07-23' and op_asgn_no=2;
update PBT_OPD_ICD10H set op_vt_no=3 where pb_cmp_cd='6' and op_hn='2014007293' and op_vt_date='2015-07-23' and op_asgn_date='2015-07-23' and op_asgn_no=3;
update PBT_OPD_ICD10H set op_vt_no=4 where pb_cmp_cd='6' and op_hn='2008211618' and op_vt_date='2015-07-23' and op_asgn_date='2015-07-23' and op_asgn_no=4;
update PBT_OPD_ICD10H set op_vt_no=5 where pb_cmp_cd='6' and op_hn='2008205017' and op_vt_date='2015-07-23' and op_asgn_date='2015-07-23' and op_asgn_no=5;
update PBT_OPD_ICD10H set op_vt_no=6 where pb_cmp_cd='6' and op_hn='2008206775' and op_vt_date='2015-07-23' and op_asgn_date='2015-07-23' and op_asgn_no=6;
update PBT_OPD_ICD10H set op_vt_no=7 where pb_cmp_cd='6' and op_hn='2008206463' and op_vt_date='2015-07-23' and op_asgn_date='2015-07-23' and op_asgn_no=7;
update PBT_OPD_ICD10H set op_vt_no=8 where pb_cmp_cd='6' and op_hn='2008201042' and op_vt_date='2015-07-23' and op_asgn_date='2015-07-23' and op_asgn_no=8;
update PBT_OPD_ICD10H set op_vt_no=9 where pb_cmp_cd='6' and op_hn='2008198918' and op_vt_date='2015-07-23' and op_asgn_date='2015-07-23' and op_asgn_no=9;
update PBT_OPD_ICD10H set op_vt_no=10 where pb_cmp_cd='6' and op_hn='2008198918' and op_vt_date='2015-07-23' and op_asgn_date='2015-07-23' and op_asgn_no=10;
update PBT_OPD_ICD10H set op_vt_no=11 where pb_cmp_cd='6' and op_hn='2008205590' and op_vt_date='2015-07-23' and op_asgn_date='2015-07-23' and op_asgn_no=11;
update PBT_OPD_ICD10H set op_vt_no=12 where pb_cmp_cd='6' and op_hn='2008201553' and op_vt_date='2015-07-23' and op_asgn_date='2015-07-23' and op_asgn_no=12;
update PBT_OPD_ICD10H set op_vt_no=13 where pb_cmp_cd='6' and op_hn='2008200051' and op_vt_date='2015-07-23' and op_asgn_date='2015-07-23' and op_asgn_no=13;
update PBT_OPD_ICD10H set op_vt_no=14 where pb_cmp_cd='6' and op_hn='2008197760' and op_vt_date='2015-07-23' and op_asgn_date='2015-07-23' and op_asgn_no=14;
update PBT_OPD_ICD10H set op_vt_no=15 where pb_cmp_cd='6' and op_hn='2008201656' and op_vt_date='2015-07-23' and op_asgn_date='2015-07-23' and op_asgn_no=15;
update PBT_OPD_ICD10H set op_vt_no=16 where pb_cmp_cd='6' and op_hn='2008201814' and op_vt_date='2015-07-23' and op_asgn_date='2015-07-23' and op_asgn_no=16;
update PBT_OPD_ICD10H set op_vt_no=17 where pb_cmp_cd='6' and op_hn='2008200208' and op_vt_date='2015-07-23' and op_asgn_date='2015-07-23' and op_asgn_no=17;
update PBT_OPD_ICD10H set op_vt_no=19 where pb_cmp_cd='6' and op_hn='2008197587' and op_vt_date='2015-07-23' and op_asgn_date='2015-07-23' and op_asgn_no=19;
update PBT_OPD_ICD10H set op_vt_no=20 where pb_cmp_cd='6' and op_hn='2008197587' and op_vt_date='2015-07-23' and op_asgn_date='2015-07-23' and op_asgn_no=20;
update PBT_OPD_ICD10H set op_vt_no=21 where pb_cmp_cd='6' and op_hn='2008197844' and op_vt_date='2015-07-23' and op_asgn_date='2015-07-23' and op_asgn_no=21;
update PBT_OPD_ICD10H set op_vt_no=22 where pb_cmp_cd='6' and op_hn='2015061681' and op_vt_date='2015-07-23' and op_asgn_date='2015-07-23' and op_asgn_no=22;
update PBT_OPD_ICD10H set op_vt_no=23 where pb_cmp_cd='6' and op_hn='2008200888' and op_vt_date='2015-07-23' and op_asgn_date='2015-07-23' and op_asgn_no=23;
update PBT_OPD_ICD10H set op_vt_no=1 where pb_cmp_cd='6' and op_hn='2008201553' and op_vt_date='2015-07-24' and op_asgn_date='2015-07-24' and op_asgn_no=1;
update PBT_OPD_ICD10H set op_vt_no=1 where pb_cmp_cd='6' and op_hn='2015009064' and op_vt_date='2015-07-25' and op_asgn_date='2015-07-25' and op_asgn_no=1;
update PBT_OPD_ICD10H set op_vt_no=1 where pb_cmp_cd='6' and op_hn='2015071873' and op_vt_date='2015-07-28' and op_asgn_date='2015-07-28' and op_asgn_no=1;
update PBT_OPD_ICD10H set op_vt_no=2 where pb_cmp_cd='6' and op_hn='2008204903' and op_vt_date='2015-07-28' and op_asgn_date='2015-07-28' and op_asgn_no=2;
update PBT_OPD_ICD10H set op_vt_no=3 where pb_cmp_cd='6' and op_hn='2008211201' and op_vt_date='2015-07-28' and op_asgn_date='2015-07-28' and op_asgn_no=3;
update PBT_OPD_ICD10H set op_vt_no=4 where pb_cmp_cd='6' and op_hn='2008204912' and op_vt_date='2015-07-28' and op_asgn_date='2015-07-28' and op_asgn_no=4;
update PBT_OPD_ICD10H set op_vt_no=5 where pb_cmp_cd='6' and op_hn='2010016996' and op_vt_date='2015-07-28' and op_asgn_date='2015-07-28' and op_asgn_no=5;
update PBT_OPD_ICD10H set op_vt_no=6 where pb_cmp_cd='6' and op_hn='2012007717' and op_vt_date='2015-07-28' and op_asgn_date='2015-07-28' and op_asgn_no=6;
update PBT_OPD_ICD10H set op_vt_no=7 where pb_cmp_cd='6' and op_hn='2014007719' and op_vt_date='2015-07-28' and op_asgn_date='2015-07-28' and op_asgn_no=7;
update PBT_OPD_ICD10H set op_vt_no=8 where pb_cmp_cd='6' and op_hn='2008201676' and op_vt_date='2015-07-28' and op_asgn_date='2015-07-28' and op_asgn_no=8;
update PBT_OPD_ICD10H set op_vt_no=9 where pb_cmp_cd='6' and op_hn='2008199402' and op_vt_date='2015-07-28' and op_asgn_date='2015-07-28' and op_asgn_no=9;
update PBT_OPD_ICD10H set op_vt_no=1 where pb_cmp_cd='6' and op_hn='2008199913' and op_vt_date='2015-07-29' and op_asgn_date='2015-07-29' and op_asgn_no=1;
update PBT_OPD_ICD10H set op_vt_no=2 where pb_cmp_cd='6' and op_hn='2008199283' and op_vt_date='2015-07-29' and op_asgn_date='2015-07-29' and op_asgn_no=2;
update PBT_OPD_ICD10H set op_vt_no=3 where pb_cmp_cd='6' and op_hn='2008207840' and op_vt_date='2015-07-29' and op_asgn_date='2015-07-29' and op_asgn_no=3;
update PBT_OPD_ICD10H set op_vt_no=4 where pb_cmp_cd='6' and op_hn='2008206965' and op_vt_date='2015-07-29' and op_asgn_date='2015-07-29' and op_asgn_no=4;
update PBT_OPD_ICD10H set op_vt_no=5 where pb_cmp_cd='6' and op_hn='2008199805' and op_vt_date='2015-07-29' and op_asgn_date='2015-07-29' and op_asgn_no=5;
update PBT_OPD_ICD10H set op_vt_no=6 where pb_cmp_cd='6' and op_hn='2008199936' and op_vt_date='2015-07-29' and op_asgn_date='2015-07-29' and op_asgn_no=6;
update PBT_OPD_ICD10H set op_vt_no=7 where pb_cmp_cd='6' and op_hn='2008201369' and op_vt_date='2015-07-29' and op_asgn_date='2015-07-29' and op_asgn_no=7;
update PBT_OPD_ICD10H set op_vt_no=8 where pb_cmp_cd='6' and op_hn='2008205299' and op_vt_date='2015-07-29' and op_asgn_date='2015-07-29' and op_asgn_no=8;
update PBT_OPD_ICD10H set op_vt_no=9 where pb_cmp_cd='6' and op_hn='2012073505' and op_vt_date='2015-07-29' and op_asgn_date='2015-07-29' and op_asgn_no=9;
update PBT_OPD_ICD10H set op_vt_no=10 where pb_cmp_cd='6' and op_hn='2009003381' and op_vt_date='2015-07-29' and op_asgn_date='2015-07-29' and op_asgn_no=10;
update PBT_OPD_ICD10H set op_vt_no=11 where pb_cmp_cd='6' and op_hn='2008199905' and op_vt_date='2015-07-29' and op_asgn_date='2015-07-29' and op_asgn_no=11;
update PBT_OPD_ICD10H set op_vt_no=12 where pb_cmp_cd='6' and op_hn='2015051750' and op_vt_date='2015-07-29' and op_asgn_date='2015-07-29' and op_asgn_no=12;
update PBT_OPD_ICD10H set op_vt_no=13 where pb_cmp_cd='6' and op_hn='2008201699' and op_vt_date='2015-07-29' and op_asgn_date='2015-07-29' and op_asgn_no=13;
update PBT_OPD_ICD10H set op_vt_no=14 where pb_cmp_cd='6' and op_hn='2010066791' and op_vt_date='2015-07-29' and op_asgn_date='2015-07-29' and op_asgn_no=14;
update PBT_OPD_ICD10H set op_vt_no=15 where pb_cmp_cd='6' and op_hn='2008205029' and op_vt_date='2015-07-29' and op_asgn_date='2015-07-29' and op_asgn_no=15;
update PBT_OPD_ICD10H set op_vt_no=16 where pb_cmp_cd='6' and op_hn='2015051754' and op_vt_date='2015-07-29' and op_asgn_date='2015-07-29' and op_asgn_no=16;
update PBT_OPD_ICD10H set op_vt_no=17 where pb_cmp_cd='6' and op_hn='2012106435' and op_vt_date='2015-07-29' and op_asgn_date='2015-07-29' and op_asgn_no=17;
update PBT_OPD_ICD10H set op_vt_no=18 where pb_cmp_cd='6' and op_hn='2008199694' and op_vt_date='2015-07-29' and op_asgn_date='2015-07-29' and op_asgn_no=18;
update PBT_OPD_ICD10H set op_vt_no=19 where pb_cmp_cd='6' and op_hn='2008200956' and op_vt_date='2015-07-29' and op_asgn_date='2015-07-29' and op_asgn_no=19;
update PBT_OPD_ICD10H set op_vt_no=20 where pb_cmp_cd='6' and op_hn='2008202899' and op_vt_date='2015-07-29' and op_asgn_date='2015-07-29' and op_asgn_no=20;
update PBT_OPD_ICD10H set op_vt_no=21 where pb_cmp_cd='6' and op_hn='2012066000' and op_vt_date='2015-07-29' and op_asgn_date='2015-07-29' and op_asgn_no=21;
update PBT_OPD_ICD10H set op_vt_no=22 where pb_cmp_cd='6' and op_hn='2008210552' and op_vt_date='2015-07-29' and op_asgn_date='2015-07-29' and op_asgn_no=22;
update PBT_OPD_ICD10H set op_vt_no=23 where pb_cmp_cd='6' and op_hn='2008198934' and op_vt_date='2015-07-29' and op_asgn_date='2015-07-29' and op_asgn_no=23;
update PBT_OPD_ICD10H set op_vt_no=24 where pb_cmp_cd='6' and op_hn='2008197700' and op_vt_date='2015-07-29' and op_asgn_date='2015-07-29' and op_asgn_no=24;
update PBT_OPD_ICD10H set op_vt_no=25 where pb_cmp_cd='6' and op_hn='2008201787' and op_vt_date='2015-07-29' and op_asgn_date='2015-07-29' and op_asgn_no=25;
update PBT_OPD_ICD10H set op_vt_no=26 where pb_cmp_cd='6' and op_hn='2008197952' and op_vt_date='2015-07-29' and op_asgn_date='2015-07-29' and op_asgn_no=26;
update PBT_OPD_ICD10H set op_vt_no=27 where pb_cmp_cd='6' and op_hn='2013017605' and op_vt_date='2015-07-29' and op_asgn_date='2015-07-29' and op_asgn_no=27;
update PBT_OPD_ICD10H set op_vt_no=28 where pb_cmp_cd='6' and op_hn='2008200060' and op_vt_date='2015-07-29' and op_asgn_date='2015-07-29' and op_asgn_no=28;



select * from PBT_OPD_ICD10H where pb_cmp_cd='6' and op_hn='2008199266' and op_vt_date='2015-06-01';

insert into PBT_OPD_ICD10H(pb_cmp_cd, op_hn, op_vt_date, op_vt_no, op_asgn_date, op_asgn_no, icd10_dr_cd, pb_user_create, pb_user_last, pb_user_now, pb_now)values('6' ,'2008199266', '2015-06-01', 3, '2015-06-01', 3,'342287' , 'KRG' , 'KRG' , 'KRG' , '2015-08-19 15:15:00');
insert into PBT_OPD_ICD10H(pb_cmp_cd, op_hn, op_vt_date, op_vt_no, op_asgn_date, op_asgn_no, icd10_dr_cd, pb_user_create, pb_user_last, pb_user_now, pb_now)values('6' ,'2008206193', '2015-06-01', 31, '2015-06-01', 31,'342287' , 'KRG' , 'KRG' , 'KRG' , '2015-08-19 15:04:28');
insert into PBT_OPD_ICD10H(pb_cmp_cd, op_hn, op_vt_date, op_vt_no, op_asgn_date, op_asgn_no, icd10_dr_cd, pb_user_create, pb_user_last, pb_user_now, pb_now)values('6' ,'2008211338', '2015-06-01', 26, '2015-06-01', 26,'342287' , 'KRG' , 'KRG' , 'KRG' , '2015-08-19 15:06:15');
insert into PBT_OPD_ICD10H(pb_cmp_cd, op_hn, op_vt_date, op_vt_no, op_asgn_date, op_asgn_no, icd10_dr_cd, pb_user_create, pb_user_last, pb_user_now, pb_now)values('6' ,'2013093346', '2015-06-01', 24, '2015-06-01', 24,'342287' , 'KRG' , 'KRG' , 'KRG' , '2015-08-19 15:09:08');
insert into PBT_OPD_ICD10H(pb_cmp_cd, op_hn, op_vt_date, op_vt_no, op_asgn_date, op_asgn_no, icd10_dr_cd, pb_user_create, pb_user_last, pb_user_now, pb_now)values('6' ,'2014030987', '2015-06-02', 3, '2015-06-02', 3,'342287' , 'KRG' , 'KRG' , 'KRG' , '2015-08-19 15:53:28');
insert into PBT_OPD_ICD10H(pb_cmp_cd, op_hn, op_vt_date, op_vt_no, op_asgn_date, op_asgn_no, icd10_dr_cd, pb_user_create, pb_user_last, pb_user_now, pb_now)values('6' ,'2015045835', '2015-06-11', 10, '2015-06-11', 10,'342287' , 'KRG' , 'KRG' , 'KRG' , '2015-08-17 11:24:07');
insert into PBT_OPD_ICD10H(pb_cmp_cd, op_hn, op_vt_date, op_vt_no, op_asgn_date, op_asgn_no, icd10_dr_cd, pb_user_create, pb_user_last, pb_user_now, pb_now)values('6' ,'2008206984', '2015-06-12', 30, '2015-06-12', 30,'342287' , 'KRG' , 'KRG' , 'KRG' , '2015-08-17 11:33:13');
insert into PBT_OPD_ICD10H(pb_cmp_cd, op_hn, op_vt_date, op_vt_no, op_asgn_date, op_asgn_no, icd10_dr_cd, pb_user_create, pb_user_last, pb_user_now, pb_now)values('6' ,'2008199471', '2015-06-17', 6, '2015-06-17', 6,'342287' , 'KRG' , 'KRG' , 'KRG' , '2015-06-19 08:04:19');
insert into PBT_OPD_ICD10H(pb_cmp_cd, op_hn, op_vt_date, op_vt_no, op_asgn_date, op_asgn_no, icd10_dr_cd, pb_user_create, pb_user_last, pb_user_now, pb_now)values('6' ,'2008210117', '2015-06-18', 22, '2015-06-18', 22,'342287' , 'KRG' , 'KRG' , 'KRG' , '2015-08-17 11:37:33');
insert into PBT_OPD_ICD10H(pb_cmp_cd, op_hn, op_vt_date, op_vt_no, op_asgn_date, op_asgn_no, icd10_dr_cd, pb_user_create, pb_user_last, pb_user_now, pb_now)values('6' ,'2008209049', '2015-06-20', 2, '2015-06-20', 2,'342287' , 'KRG' , 'KRG' , 'KRG' , '2015-08-17 11:42:45');
insert into PBT_OPD_ICD10H(pb_cmp_cd, op_hn, op_vt_date, op_vt_no, op_asgn_date, op_asgn_no, icd10_dr_cd, pb_user_create, pb_user_last, pb_user_now, pb_now)values('6' ,'2008210082', '2015-06-24', 12, '2015-06-24', 12,'342287' , 'KRG' , 'KRG' , 'KRG' , '2015-08-17 11:46:53');
insert into PBT_OPD_ICD10H(pb_cmp_cd, op_hn, op_vt_date, op_vt_no, op_asgn_date, op_asgn_no, icd10_dr_cd, pb_user_create, pb_user_last, pb_user_now, pb_now)values('6' ,'2013093346', '2015-07-03', 20, '2015-07-03', 20,'342287' , 'KRG' , 'KRG' , 'KRG' , '2015-09-18 16:12:53');



insert into PBT_OPD_ICD10H(pb_cmp_cd, op_hn, op_vt_date, op_vt_no, op_asgn_date, op_asgn_no, icd10_dr_cd, pb_user_create, pb_user_last, pb_user_now, pb_now)values('6' ,'2008199266', '2015-06-01', 3, '2015-06-01', 3, '342287', 'KRG' , 'KRG' , 'KRG' , '2015-08-19 15:15:00');
insert into PBT_OPD_ICD10H(pb_cmp_cd, op_hn, op_vt_date, op_vt_no, op_asgn_date, op_asgn_no, icd10_dr_cd, pb_user_create, pb_user_last, pb_user_now, pb_now)values('6' ,'2008206193', '2015-06-01', 31, '2015-06-01', 31, '342287', 'KRG' , 'KRG' , 'KRG' , '2015-08-19 15:04:28');
insert into PBT_OPD_ICD10H(pb_cmp_cd, op_hn, op_vt_date, op_vt_no, op_asgn_date, op_asgn_no, icd10_dr_cd, pb_user_create, pb_user_last, pb_user_now, pb_now)values('6' ,'2008211338', '2015-06-01', 26, '2015-06-01', 26, '342287', 'KRG' , 'KRG' , 'KRG' , '2015-08-19 15:06:15');
insert into PBT_OPD_ICD10H(pb_cmp_cd, op_hn, op_vt_date, op_vt_no, op_asgn_date, op_asgn_no, icd10_dr_cd, pb_user_create, pb_user_last, pb_user_now, pb_now)values('6' ,'2013093346', '2015-06-01', 24, '2015-06-01', 24, '342287', 'KRG' , 'KRG' , 'KRG' , '2015-08-19 15:09:08');
insert into PBT_OPD_ICD10H(pb_cmp_cd, op_hn, op_vt_date, op_vt_no, op_asgn_date, op_asgn_no, icd10_dr_cd, pb_user_create, pb_user_last, pb_user_now, pb_now)values('6' ,'2014030987', '2015-06-02', 3, '2015-06-02', 3, '342287', 'KRG' , 'KRG' , 'KRG' , '2015-08-19 15:53:28');
insert into PBT_OPD_ICD10H(pb_cmp_cd, op_hn, op_vt_date, op_vt_no, op_asgn_date, op_asgn_no, icd10_dr_cd, pb_user_create, pb_user_last, pb_user_now, pb_now)values('6' ,'2015045835', '2015-06-11', 10, '2015-06-11', 10, '342287', 'KRG' , 'KRG' , 'KRG' , '2015-08-17 11:24:07');
insert into PBT_OPD_ICD10H(pb_cmp_cd, op_hn, op_vt_date, op_vt_no, op_asgn_date, op_asgn_no, icd10_dr_cd, pb_user_create, pb_user_last, pb_user_now, pb_now)values('6' ,'2008206984', '2015-06-12', 30, '2015-06-12', 30, '342287', 'KRG' , 'KRG' , 'KRG' , '2015-08-17 11:33:13');
insert into PBT_OPD_ICD10H(pb_cmp_cd, op_hn, op_vt_date, op_vt_no, op_asgn_date, op_asgn_no, icd10_dr_cd, pb_user_create, pb_user_last, pb_user_now, pb_now)values('6' ,'2008199471', '2015-06-17', 6, '2015-06-17', 6, '342287', 'KRG' , 'KRG' , 'KRG' , '2015-06-19 08:04:19');
insert into PBT_OPD_ICD10H(pb_cmp_cd, op_hn, op_vt_date, op_vt_no, op_asgn_date, op_asgn_no, icd10_dr_cd, pb_user_create, pb_user_last, pb_user_now, pb_now)values('6' ,'2008210117', '2015-06-18', 22, '2015-06-18', 22, '342287', 'KRG' , 'KRG' , 'KRG' , '2015-08-17 11:37:33');
insert into PBT_OPD_ICD10H(pb_cmp_cd, op_hn, op_vt_date, op_vt_no, op_asgn_date, op_asgn_no, icd10_dr_cd, pb_user_create, pb_user_last, pb_user_now, pb_now)values('6' ,'2008209049', '2015-06-20', 2, '2015-06-20', 2, '342287', 'KRG' , 'KRG' , 'KRG' , '2015-08-17 11:42:45');
insert into PBT_OPD_ICD10H(pb_cmp_cd, op_hn, op_vt_date, op_vt_no, op_asgn_date, op_asgn_no, icd10_dr_cd, pb_user_create, pb_user_last, pb_user_now, pb_now)values('6' ,'2008210082', '2015-06-24', 12, '2015-06-24', 12, '342287', 'KRG' , 'KRG' , 'KRG' , '2015-08-17 11:46:53');
insert into PBT_OPD_ICD10H(pb_cmp_cd, op_hn, op_vt_date, op_vt_no, op_asgn_date, op_asgn_no, icd10_dr_cd, pb_user_create, pb_user_last, pb_user_now, pb_now)values('6' ,'2013093346', '2015-07-03', 20, '2015-07-03', 20, '342287', 'KRG' , 'KRG' , 'KRG' , '2015-09-18 16:12:53');










insert into BCARTransform(pb_cmp_cd, fn_pay_cd, fn_cd, fn_doc_type, bc_cd, cb_sts, io_sts, sts, bc_book_cd)values('1', '2', '110101', '002', '4002011', 'C', 'O', 'Y', '02');
insert into BCARTransform(pb_cmp_cd, fn_pay_cd, fn_cd, fn_doc_type, bc_cd, cb_sts, io_sts, sts, bc_book_cd)values('1', '2', '110102', '002', '4002011', 'C', 'O', 'Y', '02');
insert into BCARTransform(pb_cmp_cd, fn_pay_cd, fn_cd, fn_doc_type, bc_cd, cb_sts, io_sts, sts, bc_book_cd)values('1', '2', '110103', '002', '4002011', 'C', 'O', 'Y', '02');
insert into BCARTransform(pb_cmp_cd, fn_pay_cd, fn_cd, fn_doc_type, bc_cd, cb_sts, io_sts, sts, bc_book_cd)values('1', '2', '110104', '002', '4002011', 'C', 'O', 'Y', '02');
insert into BCARTransform(pb_cmp_cd, fn_pay_cd, fn_cd, fn_doc_type, bc_cd, cb_sts, io_sts, sts, bc_book_cd)values('1', '2', '110105', '002', '4002011', 'C', 'O', 'Y', '02');
insert into BCARTransform(pb_cmp_cd, fn_pay_cd, fn_cd, fn_doc_type, bc_cd, cb_sts, io_sts, sts, bc_book_cd)values('1', '2', '110106', '002', '4002011', 'C', 'O', 'Y', '02');
insert into BCARTransform(pb_cmp_cd, fn_pay_cd, fn_cd, fn_doc_type, bc_cd, cb_sts, io_sts, sts, bc_book_cd)values('1', '2', '110107', '002', '4002011', 'C', 'O', 'Y', '02');
insert into BCARTransform(pb_cmp_cd, fn_pay_cd, fn_cd, fn_doc_type, bc_cd, cb_sts, io_sts, sts, bc_book_cd)values('1', '2', '110201', '002', '4002011', 'C', 'O', 'Y', '02');
insert into BCARTransform(pb_cmp_cd, fn_pay_cd, fn_cd, fn_doc_type, bc_cd, cb_sts, io_sts, sts, bc_book_cd)values('1', '2', '110202', '002', '4002011', 'C', 'O', 'Y', '02');
insert into BCARTransform(pb_cmp_cd, fn_pay_cd, fn_cd, fn_doc_type, bc_cd, cb_sts, io_sts, sts, bc_book_cd)values('1', '2', '110203', '002', '4002011', 'C', 'O', 'Y', '02');
insert into BCARTransform(pb_cmp_cd, fn_pay_cd, fn_cd, fn_doc_type, bc_cd, cb_sts, io_sts, sts, bc_book_cd)values('1', '2', '110204', '002', '4002011', 'C', 'O', 'Y', '02');
insert into BCARTransform(pb_cmp_cd, fn_pay_cd, fn_cd, fn_doc_type, bc_cd, cb_sts, io_sts, sts, bc_book_cd)values('1', '2', '110300', '002', '4002011', 'C', 'O', 'Y', '02');
insert into BCARTransform(pb_cmp_cd, fn_pay_cd, fn_cd, fn_doc_type, bc_cd, cb_sts, io_sts, sts, bc_book_cd)values('1', '2', '110301', '002', '4002011', 'C', 'O', 'Y', '02');
insert into BCARTransform(pb_cmp_cd, fn_pay_cd, fn_cd, fn_doc_type, bc_cd, cb_sts, io_sts, sts, bc_book_cd)values('1', '2', '110302', '002', '4002011', 'C', 'O', 'Y', '02');
insert into BCARTransform(pb_cmp_cd, fn_pay_cd, fn_cd, fn_doc_type, bc_cd, cb_sts, io_sts, sts, bc_book_cd)values('1', '2', '110303', '002', '4002011', 'C', 'O', 'Y', '02');
insert into BCARTransform(pb_cmp_cd, fn_pay_cd, fn_cd, fn_doc_type, bc_cd, cb_sts, io_sts, sts, bc_book_cd)values('1', '2', '110400', '002', '4002011', 'C', 'O', 'Y', '02');
insert into BCARTransform(pb_cmp_cd, fn_pay_cd, fn_cd, fn_doc_type, bc_cd, cb_sts, io_sts, sts, bc_book_cd)values('1', '2', '110401', '002', '4002011', 'C', 'O', 'Y', '02');
insert into BCARTransform(pb_cmp_cd, fn_pay_cd, fn_cd, fn_doc_type, bc_cd, cb_sts, io_sts, sts, bc_book_cd)values('1', '2', '110402', '002', '4002011', 'C', 'O', 'Y', '02');
insert into BCARTransform(pb_cmp_cd, fn_pay_cd, fn_cd, fn_doc_type, bc_cd, cb_sts, io_sts, sts, bc_book_cd)values('1', '2', '110403', '002', '4002011', 'C', 'O', 'Y', '02');
insert into BCARTransform(pb_cmp_cd, fn_pay_cd, fn_cd, fn_doc_type, bc_cd, cb_sts, io_sts, sts, bc_book_cd)values('1', '2', '110501', '002', '4002011', 'C', 'O', 'Y', '02');
insert into BCARTransform(pb_cmp_cd, fn_pay_cd, fn_cd, fn_doc_type, bc_cd, cb_sts, io_sts, sts, bc_book_cd)values('1', '2', '110502', '002', '4002011', 'C', 'O', 'Y', '02');
insert into BCARTransform(pb_cmp_cd, fn_pay_cd, fn_cd, fn_doc_type, bc_cd, cb_sts, io_sts, sts, bc_book_cd)values('1', '2', '110503', '002', '4002011', 'C', 'O', 'Y', '02');
insert into BCARTransform(pb_cmp_cd, fn_pay_cd, fn_cd, fn_doc_type, bc_cd, cb_sts, io_sts, sts, bc_book_cd)values('1', '2', '110504', '002', '4002011', 'C', 'O', 'Y', '02');
insert into BCARTransform(pb_cmp_cd, fn_pay_cd, fn_cd, fn_doc_type, bc_cd, cb_sts, io_sts, sts, bc_book_cd)values('1', '2', '110505', '002', '4002011', 'C', 'O', 'Y', '02');
insert into BCARTransform(pb_cmp_cd, fn_pay_cd, fn_cd, fn_doc_type, bc_cd, cb_sts, io_sts, sts, bc_book_cd)values('1', '2', '110600', '002', '4002011', 'C', 'O', 'Y', '02');
insert into BCARTransform(pb_cmp_cd, fn_pay_cd, fn_cd, fn_doc_type, bc_cd, cb_sts, io_sts, sts, bc_book_cd)values('1', '2', '110601', '002', '4002011', 'C', 'O', 'Y', '02');
insert into BCARTransform(pb_cmp_cd, fn_pay_cd, fn_cd, fn_doc_type, bc_cd, cb_sts, io_sts, sts, bc_book_cd)values('1', '2', '110602', '002', '4002011', 'C', 'O', 'Y', '02');
insert into BCARTransform(pb_cmp_cd, fn_pay_cd, fn_cd, fn_doc_type, bc_cd, cb_sts, io_sts, sts, bc_book_cd)values('1', '2', '110603', '002', '4002011', 'C', 'O', 'Y', '02');
insert into BCARTransform(pb_cmp_cd, fn_pay_cd, fn_cd, fn_doc_type, bc_cd, cb_sts, io_sts, sts, bc_book_cd)values('1', '2', '110604', '002', '4002011', 'C', 'O', 'Y', '02');
insert into BCARTransform(pb_cmp_cd, fn_pay_cd, fn_cd, fn_doc_type, bc_cd, cb_sts, io_sts, sts, bc_book_cd)values('1', '2', '110605', '002', '4002011', 'C', 'O', 'Y', '02');
insert into BCARTransform(pb_cmp_cd, fn_pay_cd, fn_cd, fn_doc_type, bc_cd, cb_sts, io_sts, sts, bc_book_cd)values('1', '2', '110606', '002', '4002011', 'C', 'O', 'Y', '02');
insert into BCARTransform(pb_cmp_cd, fn_pay_cd, fn_cd, fn_doc_type, bc_cd, cb_sts, io_sts, sts, bc_book_cd)values('1', '2', '110607', '002', '4002011', 'C', 'O', 'Y', '02');
insert into BCARTransform(pb_cmp_cd, fn_pay_cd, fn_cd, fn_doc_type, bc_cd, cb_sts, io_sts, sts, bc_book_cd)values('1', '2', '110608', '002', '4002011', 'C', 'O', 'Y', '02');
insert into BCARTransform(pb_cmp_cd, fn_pay_cd, fn_cd, fn_doc_type, bc_cd, cb_sts, io_sts, sts, bc_book_cd)values('1', '2', '110700', '002', '4002011', 'C', 'O', 'Y', '02');
insert into BCARTransform(pb_cmp_cd, fn_pay_cd, fn_cd, fn_doc_type, bc_cd, cb_sts, io_sts, sts, bc_book_cd)values('1', '2', '110701', '002', '4002011', 'C', 'O', 'Y', '02');
insert into BCARTransform(pb_cmp_cd, fn_pay_cd, fn_cd, fn_doc_type, bc_cd, cb_sts, io_sts, sts, bc_book_cd)values('1', '2', '110702', '002', '4002011', 'C', 'O', 'Y', '02');
insert into BCARTransform(pb_cmp_cd, fn_pay_cd, fn_cd, fn_doc_type, bc_cd, cb_sts, io_sts, sts, bc_book_cd)values('1', '2', '110703', '002', '4002011', 'C', 'O', 'Y', '02');
insert into BCARTransform(pb_cmp_cd, fn_pay_cd, fn_cd, fn_doc_type, bc_cd, cb_sts, io_sts, sts, bc_book_cd)values('1', '2', '110704', '002', '4002011', 'C', 'O', 'Y', '02');
insert into BCARTransform(pb_cmp_cd, fn_pay_cd, fn_cd, fn_doc_type, bc_cd, cb_sts, io_sts, sts, bc_book_cd)values('1', '2', '110705', '002', '4002011', 'C', 'O', 'Y', '02');
insert into BCARTransform(pb_cmp_cd, fn_pay_cd, fn_cd, fn_doc_type, bc_cd, cb_sts, io_sts, sts, bc_book_cd)values('1', '2', '110706', '002', '4002011', 'C', 'O', 'Y', '02');
insert into BCARTransform(pb_cmp_cd, fn_pay_cd, fn_cd, fn_doc_type, bc_cd, cb_sts, io_sts, sts, bc_book_cd)values('1', '2', '110707', '002', '4002011', 'C', 'O', 'Y', '02');
insert into BCARTransform(pb_cmp_cd, fn_pay_cd, fn_cd, fn_doc_type, bc_cd, cb_sts, io_sts, sts, bc_book_cd)values('1', '2', '110708', '002', '4002011', 'C', 'O', 'Y', '02');
insert into BCARTransform(pb_cmp_cd, fn_pay_cd, fn_cd, fn_doc_type, bc_cd, cb_sts, io_sts, sts, bc_book_cd)values('1', '2', '110709', '002', '4002011', 'C', 'O', 'Y', '02');
insert into BCARTransform(pb_cmp_cd, fn_pay_cd, fn_cd, fn_doc_type, bc_cd, cb_sts, io_sts, sts, bc_book_cd)values('1', '2', '110800', '002', '4002011', 'C', 'O', 'Y', '02');
insert into BCARTransform(pb_cmp_cd, fn_pay_cd, fn_cd, fn_doc_type, bc_cd, cb_sts, io_sts, sts, bc_book_cd)values('1', '2', '110801', '002', '4002011', 'C', 'O', 'Y', '02');
insert into BCARTransform(pb_cmp_cd, fn_pay_cd, fn_cd, fn_doc_type, bc_cd, cb_sts, io_sts, sts, bc_book_cd)values('1', '2', '110802', '002', '4002011', 'C', 'O', 'Y', '02');
insert into BCARTransform(pb_cmp_cd, fn_pay_cd, fn_cd, fn_doc_type, bc_cd, cb_sts, io_sts, sts, bc_book_cd)values('1', '2', '110900', '002', '4002011', 'C', 'O', 'Y', '02');
insert into BCARTransform(pb_cmp_cd, fn_pay_cd, fn_cd, fn_doc_type, bc_cd, cb_sts, io_sts, sts, bc_book_cd)values('1', '2', '110901', '002', '4002011', 'C', 'O', 'Y', '02');
insert into BCARTransform(pb_cmp_cd, fn_pay_cd, fn_cd, fn_doc_type, bc_cd, cb_sts, io_sts, sts, bc_book_cd)values('1', '2', '110902', '002', '4002011', 'C', 'O', 'Y', '02');
insert into BCARTransform(pb_cmp_cd, fn_pay_cd, fn_cd, fn_doc_type, bc_cd, cb_sts, io_sts, sts, bc_book_cd)values('1', '2', '110903', '002', '4002011', 'C', 'O', 'Y', '02');
insert into BCARTransform(pb_cmp_cd, fn_pay_cd, fn_cd, fn_doc_type, bc_cd, cb_sts, io_sts, sts, bc_book_cd)values('1', '2', '110904', '002', '4002011', 'C', 'O', 'Y', '02');
insert into BCARTransform(pb_cmp_cd, fn_pay_cd, fn_cd, fn_doc_type, bc_cd, cb_sts, io_sts, sts, bc_book_cd)values('1', '2', '111000', '002', '4002011', 'C', 'O', 'Y', '02');
insert into BCARTransform(pb_cmp_cd, fn_pay_cd, fn_cd, fn_doc_type, bc_cd, cb_sts, io_sts, sts, bc_book_cd)values('1', '2', '111001', '002', '4002011', 'C', 'O', 'Y', '02');
insert into BCARTransform(pb_cmp_cd, fn_pay_cd, fn_cd, fn_doc_type, bc_cd, cb_sts, io_sts, sts, bc_book_cd)values('1', '2', '111100', '002', '4002011', 'C', 'O', 'Y', '02');
insert into BCARTransform(pb_cmp_cd, fn_pay_cd, fn_cd, fn_doc_type, bc_cd, cb_sts, io_sts, sts, bc_book_cd)values('1', '2', '111200', '002', '4002011', 'C', 'O', 'Y', '02');
insert into BCARTransform(pb_cmp_cd, fn_pay_cd, fn_cd, fn_doc_type, bc_cd, cb_sts, io_sts, sts, bc_book_cd)values('1', '2', '111201', '002', '4002011', 'C', 'O', 'Y', '02');
insert into BCARTransform(pb_cmp_cd, fn_pay_cd, fn_cd, fn_doc_type, bc_cd, cb_sts, io_sts, sts, bc_book_cd)values('1', '2', '111202', '002', '4002011', 'C', 'O', 'Y', '02');
insert into BCARTransform(pb_cmp_cd, fn_pay_cd, fn_cd, fn_doc_type, bc_cd, cb_sts, io_sts, sts, bc_book_cd)values('1', '2', '111203', '002', '4002011', 'C', 'O', 'Y', '02');
insert into BCARTransform(pb_cmp_cd, fn_pay_cd, fn_cd, fn_doc_type, bc_cd, cb_sts, io_sts, sts, bc_book_cd)values('1', '2', '111204', '002', '4002011', 'C', 'O', 'Y', '02');
insert into BCARTransform(pb_cmp_cd, fn_pay_cd, fn_cd, fn_doc_type, bc_cd, cb_sts, io_sts, sts, bc_book_cd)values('1', '2', '111205', '002', '4002011', 'C', 'O', 'Y', '02');
insert into BCARTransform(pb_cmp_cd, fn_pay_cd, fn_cd, fn_doc_type, bc_cd, cb_sts, io_sts, sts, bc_book_cd)values('1', '2', '111206', '002', '4002011', 'C', 'O', 'Y', '02');
insert into BCARTransform(pb_cmp_cd, fn_pay_cd, fn_cd, fn_doc_type, bc_cd, cb_sts, io_sts, sts, bc_book_cd)values('1', '2', '111207', '002', '4002011', 'C', 'O', 'Y', '02');
insert into BCARTransform(pb_cmp_cd, fn_pay_cd, fn_cd, fn_doc_type, bc_cd, cb_sts, io_sts, sts, bc_book_cd)values('1', '2', '111208', '002', '4002011', 'C', 'O', 'Y', '02');
insert into BCARTransform(pb_cmp_cd, fn_pay_cd, fn_cd, fn_doc_type, bc_cd, cb_sts, io_sts, sts, bc_book_cd)values('1', '2', '111209', '002', '4002011', 'C', 'O', 'Y', '02');
insert into BCARTransform(pb_cmp_cd, fn_pay_cd, fn_cd, fn_doc_type, bc_cd, cb_sts, io_sts, sts, bc_book_cd)values('1', '2', '111210', '002', '4002011', 'C', 'O', 'Y', '02');
insert into BCARTransform(pb_cmp_cd, fn_pay_cd, fn_cd, fn_doc_type, bc_cd, cb_sts, io_sts, sts, bc_book_cd)values('1', '2', '111211', '002', '4002011', 'C', 'O', 'Y', '02');
insert into BCARTransform(pb_cmp_cd, fn_pay_cd, fn_cd, fn_doc_type, bc_cd, cb_sts, io_sts, sts, bc_book_cd)values('1', '2', '111212', '002', '4002011', 'C', 'O', 'Y', '02');
insert into BCARTransform(pb_cmp_cd, fn_pay_cd, fn_cd, fn_doc_type, bc_cd, cb_sts, io_sts, sts, bc_book_cd)values('1', '2', '111300', '002', '4002011', 'C', 'O', 'Y', '02');
insert into BCARTransform(pb_cmp_cd, fn_pay_cd, fn_cd, fn_doc_type, bc_cd, cb_sts, io_sts, sts, bc_book_cd)values('1', '2', '111400', '002', '4002011', 'C', 'O', 'Y', '02');
insert into BCARTransform(pb_cmp_cd, fn_pay_cd, fn_cd, fn_doc_type, bc_cd, cb_sts, io_sts, sts, bc_book_cd)values('1', '2', '111401', '002', '4002011', 'C', 'O', 'Y', '02');
insert into BCARTransform(pb_cmp_cd, fn_pay_cd, fn_cd, fn_doc_type, bc_cd, cb_sts, io_sts, sts, bc_book_cd)values('1', '2', '111402', '002', '4002011', 'C', 'O', 'Y', '02');
insert into BCARTransform(pb_cmp_cd, fn_pay_cd, fn_cd, fn_doc_type, bc_cd, cb_sts, io_sts, sts, bc_book_cd)values('1', '2', '111403', '002', '4002011', 'C', 'O', 'Y', '02');
insert into BCARTransform(pb_cmp_cd, fn_pay_cd, fn_cd, fn_doc_type, bc_cd, cb_sts, io_sts, sts, bc_book_cd)values('1', '2', '111404', '002', '4002011', 'C', 'O', 'Y', '02');
insert into BCARTransform(pb_cmp_cd, fn_pay_cd, fn_cd, fn_doc_type, bc_cd, cb_sts, io_sts, sts, bc_book_cd)values('1', '2', '111405', '002', '4002011', 'C', 'O', 'Y', '02');
insert into BCARTransform(pb_cmp_cd, fn_pay_cd, fn_cd, fn_doc_type, bc_cd, cb_sts, io_sts, sts, bc_book_cd)values('1', '2', '111406', '002', '4002011', 'C', 'O', 'Y', '02');
insert into BCARTransform(pb_cmp_cd, fn_pay_cd, fn_cd, fn_doc_type, bc_cd, cb_sts, io_sts, sts, bc_book_cd)values('1', '2', '111407', '002', '4002011', 'C', 'O', 'Y', '02');
insert into BCARTransform(pb_cmp_cd, fn_pay_cd, fn_cd, fn_doc_type, bc_cd, cb_sts, io_sts, sts, bc_book_cd)values('1', '2', '111408', '002', '4002011', 'C', 'O', 'Y', '02');
insert into BCARTransform(pb_cmp_cd, fn_pay_cd, fn_cd, fn_doc_type, bc_cd, cb_sts, io_sts, sts, bc_book_cd)values('1', '2', '111409', '002', '4002011', 'C', 'O', 'Y', '02');
insert into BCARTransform(pb_cmp_cd, fn_pay_cd, fn_cd, fn_doc_type, bc_cd, cb_sts, io_sts, sts, bc_book_cd)values('1', '2', '111410', '002', '4002011', 'C', 'O', 'Y', '02');
insert into BCARTransform(pb_cmp_cd, fn_pay_cd, fn_cd, fn_doc_type, bc_cd, cb_sts, io_sts, sts, bc_book_cd)values('1', '2', '111411', '002', '4002011', 'C', 'O', 'Y', '02');
insert into BCARTransform(pb_cmp_cd, fn_pay_cd, fn_cd, fn_doc_type, bc_cd, cb_sts, io_sts, sts, bc_book_cd)values('1', '2', '111412', '002', '4002011', 'C', 'O', 'Y', '02');
insert into BCARTransform(pb_cmp_cd, fn_pay_cd, fn_cd, fn_doc_type, bc_cd, cb_sts, io_sts, sts, bc_book_cd)values('1', '2', '111413', '002', '4002011', 'C', 'O', 'Y', '02');
insert into BCARTransform(pb_cmp_cd, fn_pay_cd, fn_cd, fn_doc_type, bc_cd, cb_sts, io_sts, sts, bc_book_cd)values('1', '2', '111414', '002', '4002011', 'C', 'O', 'Y', '02');
insert into BCARTransform(pb_cmp_cd, fn_pay_cd, fn_cd, fn_doc_type, bc_cd, cb_sts, io_sts, sts, bc_book_cd)values('1', '2', '111415', '002', '4002011', 'C', 'O', 'Y', '02');
insert into BCARTransform(pb_cmp_cd, fn_pay_cd, fn_cd, fn_doc_type, bc_cd, cb_sts, io_sts, sts, bc_book_cd)values('1', '2', '111416', '002', '4002011', 'C', 'O', 'Y', '02');
insert into BCARTransform(pb_cmp_cd, fn_pay_cd, fn_cd, fn_doc_type, bc_cd, cb_sts, io_sts, sts, bc_book_cd)values('1', '2', '111500', '002', '4002011', 'C', 'O', 'Y', '02');
insert into BCARTransform(pb_cmp_cd, fn_pay_cd, fn_cd, fn_doc_type, bc_cd, cb_sts, io_sts, sts, bc_book_cd)values('1', '2', '111501', '002', '4002011', 'C', 'O', 'Y', '02');
insert into BCARTransform(pb_cmp_cd, fn_pay_cd, fn_cd, fn_doc_type, bc_cd, cb_sts, io_sts, sts, bc_book_cd)values('1', '2', '111502', '002', '4002011', 'C', 'O', 'Y', '02');
insert into BCARTransform(pb_cmp_cd, fn_pay_cd, fn_cd, fn_doc_type, bc_cd, cb_sts, io_sts, sts, bc_book_cd)values('1', '2', '111503', '002', '4002011', 'C', 'O', 'Y', '02');
insert into BCARTransform(pb_cmp_cd, fn_pay_cd, fn_cd, fn_doc_type, bc_cd, cb_sts, io_sts, sts, bc_book_cd)values('1', '2', '111504', '002', '4002011', 'C', 'O', 'Y', '02');
insert into BCARTransform(pb_cmp_cd, fn_pay_cd, fn_cd, fn_doc_type, bc_cd, cb_sts, io_sts, sts, bc_book_cd)values('1', '2', '111505', '002', '4002011', 'C', 'O', 'Y', '02');
insert into BCARTransform(pb_cmp_cd, fn_pay_cd, fn_cd, fn_doc_type, bc_cd, cb_sts, io_sts, sts, bc_book_cd)values('1', '2', '111506', '002', '4002011', 'C', 'O', 'Y', '02');
insert into BCARTransform(pb_cmp_cd, fn_pay_cd, fn_cd, fn_doc_type, bc_cd, cb_sts, io_sts, sts, bc_book_cd)values('1', '2', '111507', '002', '4002011', 'C', 'O', 'Y', '02');
insert into BCARTransform(pb_cmp_cd, fn_pay_cd, fn_cd, fn_doc_type, bc_cd, cb_sts, io_sts, sts, bc_book_cd)values('1', '2', '111508', '002', '4002011', 'C', 'O', 'Y', '02');
insert into BCARTransform(pb_cmp_cd, fn_pay_cd, fn_cd, fn_doc_type, bc_cd, cb_sts, io_sts, sts, bc_book_cd)values('1', '2', '120101', '002', '4002011', 'C', 'O', 'Y', '02');
insert into BCARTransform(pb_cmp_cd, fn_pay_cd, fn_cd, fn_doc_type, bc_cd, cb_sts, io_sts, sts, bc_book_cd)values('1', '2', '120102', '002', '4002011', 'C', 'O', 'Y', '02');
insert into BCARTransform(pb_cmp_cd, fn_pay_cd, fn_cd, fn_doc_type, bc_cd, cb_sts, io_sts, sts, bc_book_cd)values('1', '2', '120103', '002', '4002011', 'C', 'O', 'Y', '02');
insert into BCARTransform(pb_cmp_cd, fn_pay_cd, fn_cd, fn_doc_type, bc_cd, cb_sts, io_sts, sts, bc_book_cd)values('1', '2', '120104', '002', '4002011', 'C', 'O', 'Y', '02');
insert into BCARTransform(pb_cmp_cd, fn_pay_cd, fn_cd, fn_doc_type, bc_cd, cb_sts, io_sts, sts, bc_book_cd)values('1', '2', '120105', '002', '4002011', 'C', 'O', 'Y', '02');
insert into BCARTransform(pb_cmp_cd, fn_pay_cd, fn_cd, fn_doc_type, bc_cd, cb_sts, io_sts, sts, bc_book_cd)values('1', '2', '120106', '002', '4002011', 'C', 'O', 'Y', '02');
insert into BCARTransform(pb_cmp_cd, fn_pay_cd, fn_cd, fn_doc_type, bc_cd, cb_sts, io_sts, sts, bc_book_cd)values('1', '2', '120107', '002', '4002011', 'C', 'O', 'Y', '02');
insert into BCARTransform(pb_cmp_cd, fn_pay_cd, fn_cd, fn_doc_type, bc_cd, cb_sts, io_sts, sts, bc_book_cd)values('1', '2', '120108', '002', '4002011', 'C', 'O', 'Y', '02');
insert into BCARTransform(pb_cmp_cd, fn_pay_cd, fn_cd, fn_doc_type, bc_cd, cb_sts, io_sts, sts, bc_book_cd)values('1', '2', '120109', '002', '4002011', 'C', 'O', 'Y', '02');
insert into BCARTransform(pb_cmp_cd, fn_pay_cd, fn_cd, fn_doc_type, bc_cd, cb_sts, io_sts, sts, bc_book_cd)values('1', '2', '120110', '002', '4002011', 'C', 'O', 'Y', '02');
insert into BCARTransform(pb_cmp_cd, fn_pay_cd, fn_cd, fn_doc_type, bc_cd, cb_sts, io_sts, sts, bc_book_cd)values('1', '2', '120111', '002', '4002011', 'C', 'O', 'Y', '02');
insert into BCARTransform(pb_cmp_cd, fn_pay_cd, fn_cd, fn_doc_type, bc_cd, cb_sts, io_sts, sts, bc_book_cd)values('1', '2', '120112', '002', '4002011', 'C', 'O', 'Y', '02');
insert into BCARTransform(pb_cmp_cd, fn_pay_cd, fn_cd, fn_doc_type, bc_cd, cb_sts, io_sts, sts, bc_book_cd)values('1', '2', '120113', '002', '4002011', 'C', 'O', 'Y', '02');
insert into BCARTransform(pb_cmp_cd, fn_pay_cd, fn_cd, fn_doc_type, bc_cd, cb_sts, io_sts, sts, bc_book_cd)values('1', '2', '120135', '002', '4002011', 'C', 'O', 'Y', '02');
insert into BCARTransform(pb_cmp_cd, fn_pay_cd, fn_cd, fn_doc_type, bc_cd, cb_sts, io_sts, sts, bc_book_cd)values('1', '2', '120136', '002', '4002011', 'C', 'O', 'Y', '02');
insert into BCARTransform(pb_cmp_cd, fn_pay_cd, fn_cd, fn_doc_type, bc_cd, cb_sts, io_sts, sts, bc_book_cd)values('1', '2', '120200', '002', '4002011', 'C', 'O', 'Y', '02');
insert into BCARTransform(pb_cmp_cd, fn_pay_cd, fn_cd, fn_doc_type, bc_cd, cb_sts, io_sts, sts, bc_book_cd)values('1', '2', '120201', '002', '4002011', 'C', 'O', 'Y', '02');
insert into BCARTransform(pb_cmp_cd, fn_pay_cd, fn_cd, fn_doc_type, bc_cd, cb_sts, io_sts, sts, bc_book_cd)values('1', '2', '120301', '002', '4002011', 'C', 'O', 'Y', '02');
insert into BCARTransform(pb_cmp_cd, fn_pay_cd, fn_cd, fn_doc_type, bc_cd, cb_sts, io_sts, sts, bc_book_cd)values('1', '2', '120302', '002', '4002011', 'C', 'O', 'Y', '02');
insert into BCARTransform(pb_cmp_cd, fn_pay_cd, fn_cd, fn_doc_type, bc_cd, cb_sts, io_sts, sts, bc_book_cd)values('1', '2', '120303', '002', '4002011', 'C', 'O', 'Y', '02');
insert into BCARTransform(pb_cmp_cd, fn_pay_cd, fn_cd, fn_doc_type, bc_cd, cb_sts, io_sts, sts, bc_book_cd)values('1', '2', '120304', '002', '4002011', 'C', 'O', 'Y', '02');
insert into BCARTransform(pb_cmp_cd, fn_pay_cd, fn_cd, fn_doc_type, bc_cd, cb_sts, io_sts, sts, bc_book_cd)values('1', '2', '120305', '002', '4002011', 'C', 'O', 'Y', '02');
insert into BCARTransform(pb_cmp_cd, fn_pay_cd, fn_cd, fn_doc_type, bc_cd, cb_sts, io_sts, sts, bc_book_cd)values('1', '2', '160101', '002', '4002011', 'C', 'O', 'Y', '02');
insert into BCARTransform(pb_cmp_cd, fn_pay_cd, fn_cd, fn_doc_type, bc_cd, cb_sts, io_sts, sts, bc_book_cd)values('1', '2', '160102', '002', '4002011', 'C', 'O', 'Y', '02');
insert into BCARTransform(pb_cmp_cd, fn_pay_cd, fn_cd, fn_doc_type, bc_cd, cb_sts, io_sts, sts, bc_book_cd)values('1', '2', '160103', '002', '4002011', 'C', 'O', 'Y', '02');
insert into BCARTransform(pb_cmp_cd, fn_pay_cd, fn_cd, fn_doc_type, bc_cd, cb_sts, io_sts, sts, bc_book_cd)values('1', '2', '160104', '002', '4002011', 'C', 'O', 'Y', '02');
insert into BCARTransform(pb_cmp_cd, fn_pay_cd, fn_cd, fn_doc_type, bc_cd, cb_sts, io_sts, sts, bc_book_cd)values('1', '2', '160105', '002', '4002011', 'C', 'O', 'Y', '02');
insert into BCARTransform(pb_cmp_cd, fn_pay_cd, fn_cd, fn_doc_type, bc_cd, cb_sts, io_sts, sts, bc_book_cd)values('1', '2', '170101', '002', '4002011', 'C', 'O', 'Y', '02');
insert into BCARTransform(pb_cmp_cd, fn_pay_cd, fn_cd, fn_doc_type, bc_cd, cb_sts, io_sts, sts, bc_book_cd)values('1', '2', '170102', '002', '4002011', 'C', 'O', 'Y', '02');
insert into BCARTransform(pb_cmp_cd, fn_pay_cd, fn_cd, fn_doc_type, bc_cd, cb_sts, io_sts, sts, bc_book_cd)values('1', '2', '170103', '002', '4002011', 'C', 'O', 'Y', '02');
insert into BCARTransform(pb_cmp_cd, fn_pay_cd, fn_cd, fn_doc_type, bc_cd, cb_sts, io_sts, sts, bc_book_cd)values('1', '2', '170104', '002', '4002011', 'C', 'O', 'Y', '02');
insert into BCARTransform(pb_cmp_cd, fn_pay_cd, fn_cd, fn_doc_type, bc_cd, cb_sts, io_sts, sts, bc_book_cd)values('1', '2', '170105', '002', '4002011', 'C', 'O', 'Y', '02');
insert into BCARTransform(pb_cmp_cd, fn_pay_cd, fn_cd, fn_doc_type, bc_cd, cb_sts, io_sts, sts, bc_book_cd)values('1', '2', '170106', '002', '4002011', 'C', 'O', 'Y', '02');
insert into BCARTransform(pb_cmp_cd, fn_pay_cd, fn_cd, fn_doc_type, bc_cd, cb_sts, io_sts, sts, bc_book_cd)values('1', '2', '170107', '002', '4002011', 'C', 'O', 'Y', '02');
insert into BCARTransform(pb_cmp_cd, fn_pay_cd, fn_cd, fn_doc_type, bc_cd, cb_sts, io_sts, sts, bc_book_cd)values('1', '2', '170108', '002', '4002011', 'C', 'O', 'Y', '02');
insert into BCARTransform(pb_cmp_cd, fn_pay_cd, fn_cd, fn_doc_type, bc_cd, cb_sts, io_sts, sts, bc_book_cd)values('1', '2', '170109', '002', '4002011', 'C', 'O', 'Y', '02');
insert into BCARTransform(pb_cmp_cd, fn_pay_cd, fn_cd, fn_doc_type, bc_cd, cb_sts, io_sts, sts, bc_book_cd)values('1', '2', '170110', '002', '4002011', 'C', 'O', 'Y', '02');
insert into BCARTransform(pb_cmp_cd, fn_pay_cd, fn_cd, fn_doc_type, bc_cd, cb_sts, io_sts, sts, bc_book_cd)values('1', '2', '170111', '002', '4002011', 'C', 'O', 'Y', '02');
insert into BCARTransform(pb_cmp_cd, fn_pay_cd, fn_cd, fn_doc_type, bc_cd, cb_sts, io_sts, sts, bc_book_cd)values('1', '2', '170112', '002', '4002011', 'C', 'O', 'Y', '02');
insert into BCARTransform(pb_cmp_cd, fn_pay_cd, fn_cd, fn_doc_type, bc_cd, cb_sts, io_sts, sts, bc_book_cd)values('1', '2', '170113', '002', '4002011', 'C', 'O', 'Y', '02');
insert into BCARTransform(pb_cmp_cd, fn_pay_cd, fn_cd, fn_doc_type, bc_cd, cb_sts, io_sts, sts, bc_book_cd)values('1', '2', '170114', '002', '4002011', 'C', 'O', 'Y', '02');
insert into BCARTransform(pb_cmp_cd, fn_pay_cd, fn_cd, fn_doc_type, bc_cd, cb_sts, io_sts, sts, bc_book_cd)values('1', '2', '170115', '002', '4002011', 'C', 'O', 'Y', '02');
insert into BCARTransform(pb_cmp_cd, fn_pay_cd, fn_cd, fn_doc_type, bc_cd, cb_sts, io_sts, sts, bc_book_cd)values('1', '2', '170116', '002', '4002011', 'C', 'O', 'Y', '02');
insert into BCARTransform(pb_cmp_cd, fn_pay_cd, fn_cd, fn_doc_type, bc_cd, cb_sts, io_sts, sts, bc_book_cd)values('1', '2', '170117', '002', '4002011', 'C', 'O', 'Y', '02');
insert into BCARTransform(pb_cmp_cd, fn_pay_cd, fn_cd, fn_doc_type, bc_cd, cb_sts, io_sts, sts, bc_book_cd)values('1', '2', '170118', '002', '4002011', 'C', 'O', 'Y', '02');
insert into BCARTransform(pb_cmp_cd, fn_pay_cd, fn_cd, fn_doc_type, bc_cd, cb_sts, io_sts, sts, bc_book_cd)values('1', '2', '170119', '002', '4002011', 'C', 'O', 'Y', '02');
insert into BCARTransform(pb_cmp_cd, fn_pay_cd, fn_cd, fn_doc_type, bc_cd, cb_sts, io_sts, sts, bc_book_cd)values('1', '2', '170120', '002', '4002011', 'C', 'O', 'Y', '02');
insert into BCARTransform(pb_cmp_cd, fn_pay_cd, fn_cd, fn_doc_type, bc_cd, cb_sts, io_sts, sts, bc_book_cd)values('1', '2', '170121', '002', '4002011', 'C', 'O', 'Y', '02');
insert into BCARTransform(pb_cmp_cd, fn_pay_cd, fn_cd, fn_doc_type, bc_cd, cb_sts, io_sts, sts, bc_book_cd)values('1', '2', '170122', '002', '4002011', 'C', 'O', 'Y', '02');
insert into BCARTransform(pb_cmp_cd, fn_pay_cd, fn_cd, fn_doc_type, bc_cd, cb_sts, io_sts, sts, bc_book_cd)values('1', '2', '170123', '002', '4002011', 'C', 'O', 'Y', '02');
insert into BCARTransform(pb_cmp_cd, fn_pay_cd, fn_cd, fn_doc_type, bc_cd, cb_sts, io_sts, sts, bc_book_cd)values('1', '2', '170124', '002', '4002011', 'C', 'O', 'Y', '02');
insert into BCARTransform(pb_cmp_cd, fn_pay_cd, fn_cd, fn_doc_type, bc_cd, cb_sts, io_sts, sts, bc_book_cd)values('1', '2', '170125', '002', '4002011', 'C', 'O', 'Y', '02');
insert into BCARTransform(pb_cmp_cd, fn_pay_cd, fn_cd, fn_doc_type, bc_cd, cb_sts, io_sts, sts, bc_book_cd)values('1', '2', '170126', '002', '4002011', 'C', 'O', 'Y', '02');
insert into BCARTransform(pb_cmp_cd, fn_pay_cd, fn_cd, fn_doc_type, bc_cd, cb_sts, io_sts, sts, bc_book_cd)values('1', '2', '170127', '002', '4002011', 'C', 'O', 'Y', '02');
insert into BCARTransform(pb_cmp_cd, fn_pay_cd, fn_cd, fn_doc_type, bc_cd, cb_sts, io_sts, sts, bc_book_cd)values('1', '2', '170128', '002', '4002011', 'C', 'O', 'Y', '02');
insert into BCARTransform(pb_cmp_cd, fn_pay_cd, fn_cd, fn_doc_type, bc_cd, cb_sts, io_sts, sts, bc_book_cd)values('1', '2', '170129', '002', '4002011', 'C', 'O', 'Y', '02');
insert into BCARTransform(pb_cmp_cd, fn_pay_cd, fn_cd, fn_doc_type, bc_cd, cb_sts, io_sts, sts, bc_book_cd)values('1', '2', '170130', '002', '4002011', 'C', 'O', 'Y', '02');
insert into BCARTransform(pb_cmp_cd, fn_pay_cd, fn_cd, fn_doc_type, bc_cd, cb_sts, io_sts, sts, bc_book_cd)values('1', '2', '170131', '002', '4002011', 'C', 'O', 'Y', '02');
insert into BCARTransform(pb_cmp_cd, fn_pay_cd, fn_cd, fn_doc_type, bc_cd, cb_sts, io_sts, sts, bc_book_cd)values('1', '2', '170132', '002', '4002011', 'C', 'O', 'Y', '02');
insert into BCARTransform(pb_cmp_cd, fn_pay_cd, fn_cd, fn_doc_type, bc_cd, cb_sts, io_sts, sts, bc_book_cd)values('1', '2', '170133', '002', '4002011', 'C', 'O', 'Y', '02');
insert into BCARTransform(pb_cmp_cd, fn_pay_cd, fn_cd, fn_doc_type, bc_cd, cb_sts, io_sts, sts, bc_book_cd)values('1', '2', '170134', '002', '4002011', 'C', 'O', 'Y', '02');
insert into BCARTransform(pb_cmp_cd, fn_pay_cd, fn_cd, fn_doc_type, bc_cd, cb_sts, io_sts, sts, bc_book_cd)values('1', '2', '170135', '002', '4002011', 'C', 'O', 'Y', '02');
insert into BCARTransform(pb_cmp_cd, fn_pay_cd, fn_cd, fn_doc_type, bc_cd, cb_sts, io_sts, sts, bc_book_cd)values('1', '2', '18220203', '002', '4002011', 'C', 'O', 'Y', '02');
insert into BCARTransform(pb_cmp_cd, fn_pay_cd, fn_cd, fn_doc_type, bc_cd, cb_sts, io_sts, sts, bc_book_cd)values('1', '2', '18260108', '002', '4002011', 'C', 'O', 'Y', '02');
insert into BCARTransform(pb_cmp_cd, fn_pay_cd, fn_cd, fn_doc_type, bc_cd, cb_sts, io_sts, sts, bc_book_cd)values('1', '2', '210000', '002', '4002011', 'C', 'O', 'Y', '02');
insert into BCARTransform(pb_cmp_cd, fn_pay_cd, fn_cd, fn_doc_type, bc_cd, cb_sts, io_sts, sts, bc_book_cd)values('1', '2', '220000', '002', '4002011', 'C', 'O', 'Y', '02');
insert into BCARTransform(pb_cmp_cd, fn_pay_cd, fn_cd, fn_doc_type, bc_cd, cb_sts, io_sts, sts, bc_book_cd)values('1', '2', '220201', '002', '4002011', 'C', 'O', 'Y', '02');
insert into BCARTransform(pb_cmp_cd, fn_pay_cd, fn_cd, fn_doc_type, bc_cd, cb_sts, io_sts, sts, bc_book_cd)values('1', '2', '220202', '002', '4002011', 'C', 'O', 'Y', '02');
insert into BCARTransform(pb_cmp_cd, fn_pay_cd, fn_cd, fn_doc_type, bc_cd, cb_sts, io_sts, sts, bc_book_cd)values('1', '2', '230100', '002', '4002011', 'C', 'O', 'Y', '02');
insert into BCARTransform(pb_cmp_cd, fn_pay_cd, fn_cd, fn_doc_type, bc_cd, cb_sts, io_sts, sts, bc_book_cd)values('1', '2', '230101', '002', '4002011', 'C', 'O', 'Y', '02');
insert into BCARTransform(pb_cmp_cd, fn_pay_cd, fn_cd, fn_doc_type, bc_cd, cb_sts, io_sts, sts, bc_book_cd)values('1', '2', '230200', '002', '4002011', 'C', 'O', 'Y', '02');
insert into BCARTransform(pb_cmp_cd, fn_pay_cd, fn_cd, fn_doc_type, bc_cd, cb_sts, io_sts, sts, bc_book_cd)values('1', '2', '230300', '002', '4002011', 'C', 'O', 'Y', '02');
insert into BCARTransform(pb_cmp_cd, fn_pay_cd, fn_cd, fn_doc_type, bc_cd, cb_sts, io_sts, sts, bc_book_cd)values('1', '2', '230400', '002', '4002011', 'C', 'O', 'Y', '02');
insert into BCARTransform(pb_cmp_cd, fn_pay_cd, fn_cd, fn_doc_type, bc_cd, cb_sts, io_sts, sts, bc_book_cd)values('1', '2', '240000', '002', '4002011', 'C', 'O', 'Y', '02');
insert into BCARTransform(pb_cmp_cd, fn_pay_cd, fn_cd, fn_doc_type, bc_cd, cb_sts, io_sts, sts, bc_book_cd)values('1', '2', '250000', '002', '4002011', 'C', 'O', 'Y', '02');
insert into BCARTransform(pb_cmp_cd, fn_pay_cd, fn_cd, fn_doc_type, bc_cd, cb_sts, io_sts, sts, bc_book_cd)values('1', '2', '260000', '002', '4002011', 'C', 'O', 'Y', '02');
insert into BCARTransform(pb_cmp_cd, fn_pay_cd, fn_cd, fn_doc_type, bc_cd, cb_sts, io_sts, sts, bc_book_cd)values('1', '2', '260001', '002', '4002011', 'C', 'O', 'Y', '02');
insert into BCARTransform(pb_cmp_cd, fn_pay_cd, fn_cd, fn_doc_type, bc_cd, cb_sts, io_sts, sts, bc_book_cd)values('1', '2', '260002', '002', '4002011', 'C', 'O', 'Y', '02');
insert into BCARTransform(pb_cmp_cd, fn_pay_cd, fn_cd, fn_doc_type, bc_cd, cb_sts, io_sts, sts, bc_book_cd)values('1', '2', '260003', '002', '4002011', 'C', 'O', 'Y', '02');
insert into BCARTransform(pb_cmp_cd, fn_pay_cd, fn_cd, fn_doc_type, bc_cd, cb_sts, io_sts, sts, bc_book_cd)values('1', '2', '260004', '002', '4002011', 'C', 'O', 'Y', '02');
insert into BCARTransform(pb_cmp_cd, fn_pay_cd, fn_cd, fn_doc_type, bc_cd, cb_sts, io_sts, sts, bc_book_cd)values('1', '2', '260005', '002', '4002011', 'C', 'O', 'Y', '02');
insert into BCARTransform(pb_cmp_cd, fn_pay_cd, fn_cd, fn_doc_type, bc_cd, cb_sts, io_sts, sts, bc_book_cd)values('1', '2', '260006', '002', '4002011', 'C', 'O', 'Y', '02');
insert into BCARTransform(pb_cmp_cd, fn_pay_cd, fn_cd, fn_doc_type, bc_cd, cb_sts, io_sts, sts, bc_book_cd)values('1', '2', '260007', '002', '4002011', 'C', 'O', 'Y', '02');
insert into BCARTransform(pb_cmp_cd, fn_pay_cd, fn_cd, fn_doc_type, bc_cd, cb_sts, io_sts, sts, bc_book_cd)values('1', '2', '260008', '002', '4002011', 'C', 'O', 'Y', '02');
insert into BCARTransform(pb_cmp_cd, fn_pay_cd, fn_cd, fn_doc_type, bc_cd, cb_sts, io_sts, sts, bc_book_cd)values('1', '2', '260009', '002', '4002011', 'C', 'O', 'Y', '02');
insert into BCARTransform(pb_cmp_cd, fn_pay_cd, fn_cd, fn_doc_type, bc_cd, cb_sts, io_sts, sts, bc_book_cd)values('1', '2', '260010', '002', '4002011', 'C', 'O', 'Y', '02');
insert into BCARTransform(pb_cmp_cd, fn_pay_cd, fn_cd, fn_doc_type, bc_cd, cb_sts, io_sts, sts, bc_book_cd)values('1', '2', '260011', '002', '4002011', 'C', 'O', 'Y', '02');
insert into BCARTransform(pb_cmp_cd, fn_pay_cd, fn_cd, fn_doc_type, bc_cd, cb_sts, io_sts, sts, bc_book_cd)values('1', '2', '260012', '002', '4002011', 'C', 'O', 'Y', '02');
insert into BCARTransform(pb_cmp_cd, fn_pay_cd, fn_cd, fn_doc_type, bc_cd, cb_sts, io_sts, sts, bc_book_cd)values('1', '2', '260013', '002', '4002011', 'C', 'O', 'Y', '02');
insert into BCARTransform(pb_cmp_cd, fn_pay_cd, fn_cd, fn_doc_type, bc_cd, cb_sts, io_sts, sts, bc_book_cd)values('1', '2', '260014', '002', '4002011', 'C', 'O', 'Y', '02');
insert into BCARTransform(pb_cmp_cd, fn_pay_cd, fn_cd, fn_doc_type, bc_cd, cb_sts, io_sts, sts, bc_book_cd)values('1', '2', '260015', '002', '4002011', 'C', 'O', 'Y', '02');
insert into BCARTransform(pb_cmp_cd, fn_pay_cd, fn_cd, fn_doc_type, bc_cd, cb_sts, io_sts, sts, bc_book_cd)values('1', '2', '260016', '002', '4002011', 'C', 'O', 'Y', '02');
insert into BCARTransform(pb_cmp_cd, fn_pay_cd, fn_cd, fn_doc_type, bc_cd, cb_sts, io_sts, sts, bc_book_cd)values('1', '2', '260017', '002', '4002011', 'C', 'O', 'Y', '02');
insert into BCARTransform(pb_cmp_cd, fn_pay_cd, fn_cd, fn_doc_type, bc_cd, cb_sts, io_sts, sts, bc_book_cd)values('1', '2', '260018', '002', '4002011', 'C', 'O', 'Y', '02');
insert into BCARTransform(pb_cmp_cd, fn_pay_cd, fn_cd, fn_doc_type, bc_cd, cb_sts, io_sts, sts, bc_book_cd)values('1', '2', '260019', '002', '4002011', 'C', 'O', 'Y', '02');
insert into BCARTransform(pb_cmp_cd, fn_pay_cd, fn_cd, fn_doc_type, bc_cd, cb_sts, io_sts, sts, bc_book_cd)values('1', '2', '260020', '002', '4002011', 'C', 'O', 'Y', '02');
insert into BCARTransform(pb_cmp_cd, fn_pay_cd, fn_cd, fn_doc_type, bc_cd, cb_sts, io_sts, sts, bc_book_cd)values('1', '2', '260021', '002', '4002011', 'C', 'O', 'Y', '02');
insert into BCARTransform(pb_cmp_cd, fn_pay_cd, fn_cd, fn_doc_type, bc_cd, cb_sts, io_sts, sts, bc_book_cd)values('1', '2', '260022', '002', '4002011', 'C', 'O', 'Y', '02');
insert into BCARTransform(pb_cmp_cd, fn_pay_cd, fn_cd, fn_doc_type, bc_cd, cb_sts, io_sts, sts, bc_book_cd)values('1', '2', '260023', '002', '4002011', 'C', 'O', 'Y', '02');
insert into BCARTransform(pb_cmp_cd, fn_pay_cd, fn_cd, fn_doc_type, bc_cd, cb_sts, io_sts, sts, bc_book_cd)values('1', '2', '260024', '002', '4002011', 'C', 'O', 'Y', '02');
insert into BCARTransform(pb_cmp_cd, fn_pay_cd, fn_cd, fn_doc_type, bc_cd, cb_sts, io_sts, sts, bc_book_cd)values('1', '2', '260025', '002', '4002011', 'C', 'O', 'Y', '02');
insert into BCARTransform(pb_cmp_cd, fn_pay_cd, fn_cd, fn_doc_type, bc_cd, cb_sts, io_sts, sts, bc_book_cd)values('1', '2', '260026', '002', '4002011', 'C', 'O', 'Y', '02');
insert into BCARTransform(pb_cmp_cd, fn_pay_cd, fn_cd, fn_doc_type, bc_cd, cb_sts, io_sts, sts, bc_book_cd)values('1', '2', '260027', '002', '4002011', 'C', 'O', 'Y', '02');
insert into BCARTransform(pb_cmp_cd, fn_pay_cd, fn_cd, fn_doc_type, bc_cd, cb_sts, io_sts, sts, bc_book_cd)values('1', '2', '260028', '002', '4002011', 'C', 'O', 'Y', '02');
insert into BCARTransform(pb_cmp_cd, fn_pay_cd, fn_cd, fn_doc_type, bc_cd, cb_sts, io_sts, sts, bc_book_cd)values('1', '2', '260029', '002', '4002011', 'C', 'O', 'Y', '02');
insert into BCARTransform(pb_cmp_cd, fn_pay_cd, fn_cd, fn_doc_type, bc_cd, cb_sts, io_sts, sts, bc_book_cd)values('1', '2', '260030', '002', '4002011', 'C', 'O', 'Y', '02');
insert into BCARTransform(pb_cmp_cd, fn_pay_cd, fn_cd, fn_doc_type, bc_cd, cb_sts, io_sts, sts, bc_book_cd)values('1', '2', '260031', '002', '4002011', 'C', 'O', 'Y', '02');
insert into BCARTransform(pb_cmp_cd, fn_pay_cd, fn_cd, fn_doc_type, bc_cd, cb_sts, io_sts, sts, bc_book_cd)values('1', '2', '260032', '002', '4002011', 'C', 'O', 'Y', '02');
insert into BCARTransform(pb_cmp_cd, fn_pay_cd, fn_cd, fn_doc_type, bc_cd, cb_sts, io_sts, sts, bc_book_cd)values('1', '2', '260033', '002', '4002011', 'C', 'O', 'Y', '02');
insert into BCARTransform(pb_cmp_cd, fn_pay_cd, fn_cd, fn_doc_type, bc_cd, cb_sts, io_sts, sts, bc_book_cd)values('1', '2', '260034', '002', '4002011', 'C', 'O', 'Y', '02');
insert into BCARTransform(pb_cmp_cd, fn_pay_cd, fn_cd, fn_doc_type, bc_cd, cb_sts, io_sts, sts, bc_book_cd)values('1', '2', '260035', '002', '4002011', 'C', 'O', 'Y', '02');
insert into BCARTransform(pb_cmp_cd, fn_pay_cd, fn_cd, fn_doc_type, bc_cd, cb_sts, io_sts, sts, bc_book_cd)values('1', '2', '260036', '002', '4002011', 'C', 'O', 'Y', '02');
insert into BCARTransform(pb_cmp_cd, fn_pay_cd, fn_cd, fn_doc_type, bc_cd, cb_sts, io_sts, sts, bc_book_cd)values('1', '2', '260037', '002', '4002011', 'C', 'O', 'Y', '02');
insert into BCARTransform(pb_cmp_cd, fn_pay_cd, fn_cd, fn_doc_type, bc_cd, cb_sts, io_sts, sts, bc_book_cd)values('1', '2', '260038', '002', '4002011', 'C', 'O', 'Y', '02');
insert into BCARTransform(pb_cmp_cd, fn_pay_cd, fn_cd, fn_doc_type, bc_cd, cb_sts, io_sts, sts, bc_book_cd)values('1', '2', '260039', '002', '4002011', 'C', 'O', 'Y', '02');
insert into BCARTransform(pb_cmp_cd, fn_pay_cd, fn_cd, fn_doc_type, bc_cd, cb_sts, io_sts, sts, bc_book_cd)values('1', '2', '260040', '002', '4002011', 'C', 'O', 'Y', '02');
insert into BCARTransform(pb_cmp_cd, fn_pay_cd, fn_cd, fn_doc_type, bc_cd, cb_sts, io_sts, sts, bc_book_cd)values('1', '2', '260041', '002', '4002011', 'C', 'O', 'Y', '02');
insert into BCARTransform(pb_cmp_cd, fn_pay_cd, fn_cd, fn_doc_type, bc_cd, cb_sts, io_sts, sts, bc_book_cd)values('1', '2', '260042', '002', '4002011', 'C', 'O', 'Y', '02');
insert into BCARTransform(pb_cmp_cd, fn_pay_cd, fn_cd, fn_doc_type, bc_cd, cb_sts, io_sts, sts, bc_book_cd)values('1', '2', '260043', '002', '4002011', 'C', 'O', 'Y', '02');
insert into BCARTransform(pb_cmp_cd, fn_pay_cd, fn_cd, fn_doc_type, bc_cd, cb_sts, io_sts, sts, bc_book_cd)values('1', '2', '260044', '002', '4002011', 'C', 'O', 'Y', '02');
insert into BCARTransform(pb_cmp_cd, fn_pay_cd, fn_cd, fn_doc_type, bc_cd, cb_sts, io_sts, sts, bc_book_cd)values('1', '2', '260045', '002', '4002011', 'C', 'O', 'Y', '02');
insert into BCARTransform(pb_cmp_cd, fn_pay_cd, fn_cd, fn_doc_type, bc_cd, cb_sts, io_sts, sts, bc_book_cd)values('1', '2', '260046', '002', '4002011', 'C', 'O', 'Y', '02');
insert into BCARTransform(pb_cmp_cd, fn_pay_cd, fn_cd, fn_doc_type, bc_cd, cb_sts, io_sts, sts, bc_book_cd)values('1', '2', '260047', '002', '4002011', 'C', 'O', 'Y', '02');
insert into BCARTransform(pb_cmp_cd, fn_pay_cd, fn_cd, fn_doc_type, bc_cd, cb_sts, io_sts, sts, bc_book_cd)values('1', '2', '260048', '002', '4002011', 'C', 'O', 'Y', '02');
insert into BCARTransform(pb_cmp_cd, fn_pay_cd, fn_cd, fn_doc_type, bc_cd, cb_sts, io_sts, sts, bc_book_cd)values('1', '2', '260049', '002', '4002011', 'C', 'O', 'Y', '02');
insert into BCARTransform(pb_cmp_cd, fn_pay_cd, fn_cd, fn_doc_type, bc_cd, cb_sts, io_sts, sts, bc_book_cd)values('1', '2', '260050', '002', '4002011', 'C', 'O', 'Y', '02');
insert into BCARTransform(pb_cmp_cd, fn_pay_cd, fn_cd, fn_doc_type, bc_cd, cb_sts, io_sts, sts, bc_book_cd)values('1', '2', '260051', '002', '4002011', 'C', 'O', 'Y', '02');
insert into BCARTransform(pb_cmp_cd, fn_pay_cd, fn_cd, fn_doc_type, bc_cd, cb_sts, io_sts, sts, bc_book_cd)values('1', '2', '260052', '002', '4002011', 'C', 'O', 'Y', '02');
insert into BCARTransform(pb_cmp_cd, fn_pay_cd, fn_cd, fn_doc_type, bc_cd, cb_sts, io_sts, sts, bc_book_cd)values('1', '2', '260053', '002', '4002011', 'C', 'O', 'Y', '02');
insert into BCARTransform(pb_cmp_cd, fn_pay_cd, fn_cd, fn_doc_type, bc_cd, cb_sts, io_sts, sts, bc_book_cd)values('1', '2', '260054', '002', '4002011', 'C', 'O', 'Y', '02');
insert into BCARTransform(pb_cmp_cd, fn_pay_cd, fn_cd, fn_doc_type, bc_cd, cb_sts, io_sts, sts, bc_book_cd)values('1', '2', '260055', '002', '4002011', 'C', 'O', 'Y', '02');
insert into BCARTransform(pb_cmp_cd, fn_pay_cd, fn_cd, fn_doc_type, bc_cd, cb_sts, io_sts, sts, bc_book_cd)values('1', '2', '260056', '002', '4002011', 'C', 'O', 'Y', '02');
insert into BCARTransform(pb_cmp_cd, fn_pay_cd, fn_cd, fn_doc_type, bc_cd, cb_sts, io_sts, sts, bc_book_cd)values('1', '2', '260057', '002', '4002011', 'C', 'O', 'Y', '02');
insert into BCARTransform(pb_cmp_cd, fn_pay_cd, fn_cd, fn_doc_type, bc_cd, cb_sts, io_sts, sts, bc_book_cd)values('1', '2', '260058', '002', '4002011', 'C', 'O', 'Y', '02');
insert into BCARTransform(pb_cmp_cd, fn_pay_cd, fn_cd, fn_doc_type, bc_cd, cb_sts, io_sts, sts, bc_book_cd)values('1', '2', '260101', '002', '4002011', 'C', 'O', 'Y', '02');
insert into BCARTransform(pb_cmp_cd, fn_pay_cd, fn_cd, fn_doc_type, bc_cd, cb_sts, io_sts, sts, bc_book_cd)values('1', '2', '260102', '002', '4002011', 'C', 'O', 'Y', '02');
insert into BCARTransform(pb_cmp_cd, fn_pay_cd, fn_cd, fn_doc_type, bc_cd, cb_sts, io_sts, sts, bc_book_cd)values('1', '2', '260103', '002', '4002011', 'C', 'O', 'Y', '02');
insert into BCARTransform(pb_cmp_cd, fn_pay_cd, fn_cd, fn_doc_type, bc_cd, cb_sts, io_sts, sts, bc_book_cd)values('1', '2', '260104', '002', '4002011', 'C', 'O', 'Y', '02');
insert into BCARTransform(pb_cmp_cd, fn_pay_cd, fn_cd, fn_doc_type, bc_cd, cb_sts, io_sts, sts, bc_book_cd)values('1', '2', '260105', '002', '4002011', 'C', 'O', 'Y', '02');
insert into BCARTransform(pb_cmp_cd, fn_pay_cd, fn_cd, fn_doc_type, bc_cd, cb_sts, io_sts, sts, bc_book_cd)values('1', '2', '260106', '002', '4002011', 'C', 'O', 'Y', '02');
insert into BCARTransform(pb_cmp_cd, fn_pay_cd, fn_cd, fn_doc_type, bc_cd, cb_sts, io_sts, sts, bc_book_cd)values('1', '2', '260107', '002', '4002011', 'C', 'O', 'Y', '02');
insert into BCARTransform(pb_cmp_cd, fn_pay_cd, fn_cd, fn_doc_type, bc_cd, cb_sts, io_sts, sts, bc_book_cd)values('1', '2', '260108', '002', '4002011', 'C', 'O', 'Y', '02');
insert into BCARTransform(pb_cmp_cd, fn_pay_cd, fn_cd, fn_doc_type, bc_cd, cb_sts, io_sts, sts, bc_book_cd)values('1', '2', '260109', '002', '4002011', 'C', 'O', 'Y', '02');
insert into BCARTransform(pb_cmp_cd, fn_pay_cd, fn_cd, fn_doc_type, bc_cd, cb_sts, io_sts, sts, bc_book_cd)values('1', '2', '260110', '002', '4002011', 'C', 'O', 'Y', '02');
insert into BCARTransform(pb_cmp_cd, fn_pay_cd, fn_cd, fn_doc_type, bc_cd, cb_sts, io_sts, sts, bc_book_cd)values('1', '2', '260111', '002', '4002011', 'C', 'O', 'Y', '02');
insert into BCARTransform(pb_cmp_cd, fn_pay_cd, fn_cd, fn_doc_type, bc_cd, cb_sts, io_sts, sts, bc_book_cd)values('1', '2', '260112', '002', '4002011', 'C', 'O', 'Y', '02');
insert into BCARTransform(pb_cmp_cd, fn_pay_cd, fn_cd, fn_doc_type, bc_cd, cb_sts, io_sts, sts, bc_book_cd)values('1', '2', '290039', '002', '4002011', 'C', 'O', 'Y', '02');
insert into BCARTransform(pb_cmp_cd, fn_pay_cd, fn_cd, fn_doc_type, bc_cd, cb_sts, io_sts, sts, bc_book_cd)values('1', '2', '310000', '002', '4002011', 'C', 'O', 'Y', '02');
insert into BCARTransform(pb_cmp_cd, fn_pay_cd, fn_cd, fn_doc_type, bc_cd, cb_sts, io_sts, sts, bc_book_cd)values('1', '2', '510502', '002', '4002011', 'C', 'O', 'Y', '02');
insert into BCARTransform(pb_cmp_cd, fn_pay_cd, fn_cd, fn_doc_type, bc_cd, cb_sts, io_sts, sts, bc_book_cd)values('1', '2', '600001', '002', '4002011', 'C', 'O', 'Y', '02');
insert into BCARTransform(pb_cmp_cd, fn_pay_cd, fn_cd, fn_doc_type, bc_cd, cb_sts, io_sts, sts, bc_book_cd)values('1', '2', '600002', '002', '4002011', 'C', 'O', 'Y', '02');
insert into BCARTransform(pb_cmp_cd, fn_pay_cd, fn_cd, fn_doc_type, bc_cd, cb_sts, io_sts, sts, bc_book_cd)values('1', '2', '600003', '002', '4002011', 'C', 'O', 'Y', '02');
insert into BCARTransform(pb_cmp_cd, fn_pay_cd, fn_cd, fn_doc_type, bc_cd, cb_sts, io_sts, sts, bc_book_cd)values('1', '2', '600004', '002', '4002011', 'C', 'O', 'Y', '02');
insert into BCARTransform(pb_cmp_cd, fn_pay_cd, fn_cd, fn_doc_type, bc_cd, cb_sts, io_sts, sts, bc_book_cd)values('1', '2', '600005', '002', '4002011', 'C', 'O', 'Y', '02');
insert into BCARTransform(pb_cmp_cd, fn_pay_cd, fn_cd, fn_doc_type, bc_cd, cb_sts, io_sts, sts, bc_book_cd)values('1', '2', '600006', '002', '4002011', 'C', 'O', 'Y', '02');
insert into BCARTransform(pb_cmp_cd, fn_pay_cd, fn_cd, fn_doc_type, bc_cd, cb_sts, io_sts, sts, bc_book_cd)values('1', '2', '600007', '002', '4002011', 'C', 'O', 'Y', '02');
insert into BCARTransform(pb_cmp_cd, fn_pay_cd, fn_cd, fn_doc_type, bc_cd, cb_sts, io_sts, sts, bc_book_cd)values('1', '2', '600008', '002', '4002011', 'C', 'O', 'Y', '02');
insert into BCARTransform(pb_cmp_cd, fn_pay_cd, fn_cd, fn_doc_type, bc_cd, cb_sts, io_sts, sts, bc_book_cd)values('1', '2', '600009', '002', '4002011', 'C', 'O', 'Y', '02');
insert into BCARTransform(pb_cmp_cd, fn_pay_cd, fn_cd, fn_doc_type, bc_cd, cb_sts, io_sts, sts, bc_book_cd)values('1', '2', '600010', '002', '4002011', 'C', 'O', 'Y', '02');
insert into BCARTransform(pb_cmp_cd, fn_pay_cd, fn_cd, fn_doc_type, bc_cd, cb_sts, io_sts, sts, bc_book_cd)values('1', '2', '600011', '002', '4002011', 'C', 'O', 'Y', '02');
insert into BCARTransform(pb_cmp_cd, fn_pay_cd, fn_cd, fn_doc_type, bc_cd, cb_sts, io_sts, sts, bc_book_cd)values('1', '2', '700001', '002', '4002011', 'C', 'O', 'Y', '02');
insert into BCARTransform(pb_cmp_cd, fn_pay_cd, fn_cd, fn_doc_type, bc_cd, cb_sts, io_sts, sts, bc_book_cd)values('1', '2', '700002', '002', '4002011', 'C', 'O', 'Y', '02');
insert into BCARTransform(pb_cmp_cd, fn_pay_cd, fn_cd, fn_doc_type, bc_cd, cb_sts, io_sts, sts, bc_book_cd)values('1', '2', '700003', '002', '4002011', 'C', 'O', 'Y', '02');
insert into BCARTransform(pb_cmp_cd, fn_pay_cd, fn_cd, fn_doc_type, bc_cd, cb_sts, io_sts, sts, bc_book_cd)values('1', '2', '700005', '002', '4002011', 'C', 'O', 'Y', '02');
insert into BCARTransform(pb_cmp_cd, fn_pay_cd, fn_cd, fn_doc_type, bc_cd, cb_sts, io_sts, sts, bc_book_cd)values('1', '2', '700006', '002', '4002011', 'C', 'O', 'Y', '02');
insert into BCARTransform(pb_cmp_cd, fn_pay_cd, fn_cd, fn_doc_type, bc_cd, cb_sts, io_sts, sts, bc_book_cd)values('1', '2', '80', '002', '4002011', 'C', 'O', 'Y', '02');
insert into BCARTransform(pb_cmp_cd, fn_pay_cd, fn_cd, fn_doc_type, bc_cd, cb_sts, io_sts, sts, bc_book_cd)values('1', '2', '800001', '002', '4002011', 'C', 'O', 'Y', '02');
insert into BCARTransform(pb_cmp_cd, fn_pay_cd, fn_cd, fn_doc_type, bc_cd, cb_sts, io_sts, sts, bc_book_cd)values('1', '2', '800002', '002', '4002011', 'C', 'O', 'Y', '02');
insert into BCARTransform(pb_cmp_cd, fn_pay_cd, fn_cd, fn_doc_type, bc_cd, cb_sts, io_sts, sts, bc_book_cd)values('1', '2', '800003', '002', '4002011', 'C', 'O', 'Y', '02');
insert into BCARTransform(pb_cmp_cd, fn_pay_cd, fn_cd, fn_doc_type, bc_cd, cb_sts, io_sts, sts, bc_book_cd)values('1', '2', '800004', '002', '4002011', 'C', 'O', 'Y', '02');
insert into BCARTransform(pb_cmp_cd, fn_pay_cd, fn_cd, fn_doc_type, bc_cd, cb_sts, io_sts, sts, bc_book_cd)values('1', '2', '800005', '002', '4002011', 'C', 'O', 'Y', '02');
insert into BCARTransform(pb_cmp_cd, fn_pay_cd, fn_cd, fn_doc_type, bc_cd, cb_sts, io_sts, sts, bc_book_cd)values('1', '2', '800006', '002', '4002011', 'C', 'O', 'Y', '02');
insert into BCARTransform(pb_cmp_cd, fn_pay_cd, fn_cd, fn_doc_type, bc_cd, cb_sts, io_sts, sts, bc_book_cd)values('1', '2', '800007', '002', '4002011', 'C', 'O', 'Y', '02');
insert into BCARTransform(pb_cmp_cd, fn_pay_cd, fn_cd, fn_doc_type, bc_cd, cb_sts, io_sts, sts, bc_book_cd)values('1', '2', '800008', '002', '4002011', 'C', 'O', 'Y', '02');
insert into BCARTransform(pb_cmp_cd, fn_pay_cd, fn_cd, fn_doc_type, bc_cd, cb_sts, io_sts, sts, bc_book_cd)values('1', '2', '800009', '002', '4002011', 'C', 'O', 'Y', '02');
insert into BCARTransform(pb_cmp_cd, fn_pay_cd, fn_cd, fn_doc_type, bc_cd, cb_sts, io_sts, sts, bc_book_cd)values('1', '2', '800010', '002', '4002011', 'C', 'O', 'Y', '02');
insert into BCARTransform(pb_cmp_cd, fn_pay_cd, fn_cd, fn_doc_type, bc_cd, cb_sts, io_sts, sts, bc_book_cd)values('1', '2', '800011', '002', '4002011', 'C', 'O', 'Y', '02');
insert into BCARTransform(pb_cmp_cd, fn_pay_cd, fn_cd, fn_doc_type, bc_cd, cb_sts, io_sts, sts, bc_book_cd)values('1', '2', '800012', '002', '4002011', 'C', 'O', 'Y', '02');
insert into BCARTransform(pb_cmp_cd, fn_pay_cd, fn_cd, fn_doc_type, bc_cd, cb_sts, io_sts, sts, bc_book_cd)values('1', '2', '800013', '002', '4002011', 'C', 'O', 'Y', '02');
insert into BCARTransform(pb_cmp_cd, fn_pay_cd, fn_cd, fn_doc_type, bc_cd, cb_sts, io_sts, sts, bc_book_cd)values('1', '2', '800014', '002', '4002011', 'C', 'O', 'Y', '02');
insert into BCARTransform(pb_cmp_cd, fn_pay_cd, fn_cd, fn_doc_type, bc_cd, cb_sts, io_sts, sts, bc_book_cd)values('1', '2', '800015', '002', '4002011', 'C', 'O', 'Y', '02');
insert into BCARTransform(pb_cmp_cd, fn_pay_cd, fn_cd, fn_doc_type, bc_cd, cb_sts, io_sts, sts, bc_book_cd)values('1', '2', '800016', '002', '4002011', 'C', 'O', 'Y', '02');
insert into BCARTransform(pb_cmp_cd, fn_pay_cd, fn_cd, fn_doc_type, bc_cd, cb_sts, io_sts, sts, bc_book_cd)values('1', '2', '800017', '002', '4002011', 'C', 'O', 'Y', '02');
insert into BCARTransform(pb_cmp_cd, fn_pay_cd, fn_cd, fn_doc_type, bc_cd, cb_sts, io_sts, sts, bc_book_cd)values('1', '2', '800018', '002', '4002011', 'C', 'O', 'Y', '02');
insert into BCARTransform(pb_cmp_cd, fn_pay_cd, fn_cd, fn_doc_type, bc_cd, cb_sts, io_sts, sts, bc_book_cd)values('1', '2', '800019', '002', '4002011', 'C', 'O', 'Y', '02');
insert into BCARTransform(pb_cmp_cd, fn_pay_cd, fn_cd, fn_doc_type, bc_cd, cb_sts, io_sts, sts, bc_book_cd)values('1', '2', '800020', '002', '4002011', 'C', 'O', 'Y', '02');
insert into BCARTransform(pb_cmp_cd, fn_pay_cd, fn_cd, fn_doc_type, bc_cd, cb_sts, io_sts, sts, bc_book_cd)values('1', '2', '81', '002', '4002011', 'C', 'O', 'Y', '02');
insert into BCARTransform(pb_cmp_cd, fn_pay_cd, fn_cd, fn_doc_type, bc_cd, cb_sts, io_sts, sts, bc_book_cd)values('1', '2', '82', '002', '4002011', 'C', 'O', 'Y', '02');
insert into BCARTransform(pb_cmp_cd, fn_pay_cd, fn_cd, fn_doc_type, bc_cd, cb_sts, io_sts, sts, bc_book_cd)values('1', '2', '83', '002', '4002011', 'C', 'O', 'Y', '02');
insert into BCARTransform(pb_cmp_cd, fn_pay_cd, fn_cd, fn_doc_type, bc_cd, cb_sts, io_sts, sts, bc_book_cd)values('1', '2', '84', '002', '4002011', 'C', 'O', 'Y', '02');
insert into BCARTransform(pb_cmp_cd, fn_pay_cd, fn_cd, fn_doc_type, bc_cd, cb_sts, io_sts, sts, bc_book_cd)values('1', '2', '85', '002', '4002011', 'C', 'O', 'Y', '02');
insert into BCARTransform(pb_cmp_cd, fn_pay_cd, fn_cd, fn_doc_type, bc_cd, cb_sts, io_sts, sts, bc_book_cd)values('1', '2', '86', '002', '4002011', 'C', 'O', 'Y', '02');
insert into BCARTransform(pb_cmp_cd, fn_pay_cd, fn_cd, fn_doc_type, bc_cd, cb_sts, io_sts, sts, bc_book_cd)values('1', '2', '900001', '002', '4002011', 'C', 'O', 'Y', '02');
insert into BCARTransform(pb_cmp_cd, fn_pay_cd, fn_cd, fn_doc_type, bc_cd, cb_sts, io_sts, sts, bc_book_cd)values('1', '2', '900002', '002', '4002011', 'C', 'O', 'Y', '02');
insert into BCARTransform(pb_cmp_cd, fn_pay_cd, fn_cd, fn_doc_type, bc_cd, cb_sts, io_sts, sts, bc_book_cd)values('1', '2', '900003', '002', '4002011', 'C', 'O', 'Y', '02');
insert into BCARTransform(pb_cmp_cd, fn_pay_cd, fn_cd, fn_doc_type, bc_cd, cb_sts, io_sts, sts, bc_book_cd)values('1', '2', '900004', '002', '4002011', 'C', 'O', 'Y', '02');
insert into BCARTransform(pb_cmp_cd, fn_pay_cd, fn_cd, fn_doc_type, bc_cd, cb_sts, io_sts, sts, bc_book_cd)values('1', '2', '900005', '002', '4002011', 'C', 'O', 'Y', '02');
insert into BCARTransform(pb_cmp_cd, fn_pay_cd, fn_cd, fn_doc_type, bc_cd, cb_sts, io_sts, sts, bc_book_cd)values('1', '2', '900006', '002', '4002011', 'C', 'O', 'Y', '02');
insert into BCARTransform(pb_cmp_cd, fn_pay_cd, fn_cd, fn_doc_type, bc_cd, cb_sts, io_sts, sts, bc_book_cd)values('1', '2', '900007', '002', '4002011', 'C', 'O', 'Y', '02');
insert into BCARTransform(pb_cmp_cd, fn_pay_cd, fn_cd, fn_doc_type, bc_cd, cb_sts, io_sts, sts, bc_book_cd)values('1', '2', '900008', '002', '4002011', 'C', 'O', 'Y', '02');
insert into BCARTransform(pb_cmp_cd, fn_pay_cd, fn_cd, fn_doc_type, bc_cd, cb_sts, io_sts, sts, bc_book_cd)values('1', '2', '900009', '002', '4002011', 'C', 'O', 'Y', '02');
insert into BCARTransform(pb_cmp_cd, fn_pay_cd, fn_cd, fn_doc_type, bc_cd, cb_sts, io_sts, sts, bc_book_cd)values('1', '2', '900010', '002', '4002011', 'C', 'O', 'Y', '02');
insert into BCARTransform(pb_cmp_cd, fn_pay_cd, fn_cd, fn_doc_type, bc_cd, cb_sts, io_sts, sts, bc_book_cd)values('1', '2', '900011', '002', '4002011', 'C', 'O', 'Y', '02');
insert into BCARTransform(pb_cmp_cd, fn_pay_cd, fn_cd, fn_doc_type, bc_cd, cb_sts, io_sts, sts, bc_book_cd)values('1', '2', '900012', '002', '4002011', 'C', 'O', 'Y', '02');
insert into BCARTransform(pb_cmp_cd, fn_pay_cd, fn_cd, fn_doc_type, bc_cd, cb_sts, io_sts, sts, bc_book_cd)values('1', '2', '900013', '002', '4002011', 'C', 'O', 'Y', '02');
insert into BCARTransform(pb_cmp_cd, fn_pay_cd, fn_cd, fn_doc_type, bc_cd, cb_sts, io_sts, sts, bc_book_cd)values('1', '2', '900014', '002', '4002011', 'C', 'O', 'Y', '02');
insert into BCARTransform(pb_cmp_cd, fn_pay_cd, fn_cd, fn_doc_type, bc_cd, cb_sts, io_sts, sts, bc_book_cd)values('1', '2', '900015', '002', '4002011', 'C', 'O', 'Y', '02');
insert into BCARTransform(pb_cmp_cd, fn_pay_cd, fn_cd, fn_doc_type, bc_cd, cb_sts, io_sts, sts, bc_book_cd)values('1', '2', '900016', '002', '4002011', 'C', 'O', 'Y', '02');
insert into BCARTransform(pb_cmp_cd, fn_pay_cd, fn_cd, fn_doc_type, bc_cd, cb_sts, io_sts, sts, bc_book_cd)values('1', '2', '900017', '002', '4002011', 'C', 'O', 'Y', '02');
insert into BCARTransform(pb_cmp_cd, fn_pay_cd, fn_cd, fn_doc_type, bc_cd, cb_sts, io_sts, sts, bc_book_cd)values('1', '2', '900018', '002', '4002011', 'C', 'O', 'Y', '02');
insert into BCARTransform(pb_cmp_cd, fn_pay_cd, fn_cd, fn_doc_type, bc_cd, cb_sts, io_sts, sts, bc_book_cd)values('1', '2', '900019', '002', '4002011', 'C', 'O', 'Y', '02');
insert into BCARTransform(pb_cmp_cd, fn_pay_cd, fn_cd, fn_doc_type, bc_cd, cb_sts, io_sts, sts, bc_book_cd)values('1', '2', '900020', '002', '4002011', 'C', 'O', 'Y', '02');
insert into BCARTransform(pb_cmp_cd, fn_pay_cd, fn_cd, fn_doc_type, bc_cd, cb_sts, io_sts, sts, bc_book_cd)values('1', '2', '91', '002', '4002011', 'C', 'O', 'Y', '02');
insert into BCARTransform(pb_cmp_cd, fn_pay_cd, fn_cd, fn_doc_type, bc_cd, cb_sts, io_sts, sts, bc_book_cd)values('1', '2', '92', '002', '4002011', 'C', 'O', 'Y', '02');
insert into BCARTransform(pb_cmp_cd, fn_pay_cd, fn_cd, fn_doc_type, bc_cd, cb_sts, io_sts, sts, bc_book_cd)values('1', '2', '93', '002', '4002011', 'C', 'O', 'Y', '02');
insert into BCARTransform(pb_cmp_cd, fn_pay_cd, fn_cd, fn_doc_type, bc_cd, cb_sts, io_sts, sts, bc_book_cd)values('1', '2', '94', '002', '4002011', 'C', 'O', 'Y', '02');
insert into BCARTransform(pb_cmp_cd, fn_pay_cd, fn_cd, fn_doc_type, bc_cd, cb_sts, io_sts, sts, bc_book_cd)values('1', '2', '95', '002', '4002011', 'C', 'O', 'Y', '02');
insert into BCARTransform(pb_cmp_cd, fn_pay_cd, fn_cd, fn_doc_type, bc_cd, cb_sts, io_sts, sts, bc_book_cd)values('1', '2', '96', '002', '4002011', 'C', 'O', 'Y', '02');
insert into BCARTransform(pb_cmp_cd, fn_pay_cd, fn_cd, fn_doc_type, bc_cd, cb_sts, io_sts, sts, bc_book_cd)values('1', '2', '97', '002', '4002011', 'C', 'O', 'Y', '02');
insert into BCARTransform(pb_cmp_cd, fn_pay_cd, fn_cd, fn_doc_type, bc_cd, cb_sts, io_sts, sts, bc_book_cd)values('1', '2', '98', '002', '4002011', 'C', 'O', 'Y', '02');
insert into BCARTransform(pb_cmp_cd, fn_pay_cd, fn_cd, fn_doc_type, bc_cd, cb_sts, io_sts, sts, bc_book_cd)values('1', '2', '99', '002', '4002011', 'C', 'O', 'Y', '02');
insert into BCARTransform(pb_cmp_cd, fn_pay_cd, fn_cd, fn_doc_type, bc_cd, cb_sts, io_sts, sts, bc_book_cd)values('1', '2', '99.1', '002', '4002011', 'C', 'O', 'Y', '02');
insert into BCARTransform(pb_cmp_cd, fn_pay_cd, fn_cd, fn_doc_type, bc_cd, cb_sts, io_sts, sts, bc_book_cd)values('1', '2', '99.2', '002', '4002011', 'C', 'O', 'Y', '02');
insert into BCARTransform(pb_cmp_cd, fn_pay_cd, fn_cd, fn_doc_type, bc_cd, cb_sts, io_sts, sts, bc_book_cd)values('1', '2', '99.3', '002', '4002011', 'C', 'O', 'Y', '02');
insert into BCARTransform(pb_cmp_cd, fn_pay_cd, fn_cd, fn_doc_type, bc_cd, cb_sts, io_sts, sts, bc_book_cd)values('1', '2', '99.4', '002', '4002011', 'C', 'O', 'Y', '02');
insert into BCARTransform(pb_cmp_cd, fn_pay_cd, fn_cd, fn_doc_type, bc_cd, cb_sts, io_sts, sts, bc_book_cd)values('1', '2', '99.5', '002', '4002011', 'C', 'O', 'Y', '02');
insert into BCARTransform(pb_cmp_cd, fn_pay_cd, fn_cd, fn_doc_type, bc_cd, cb_sts, io_sts, sts, bc_book_cd)values('1', '2', '99.6', '002', '4002011', 'C', 'O', 'Y', '02');
insert into BCARTransform(pb_cmp_cd, fn_pay_cd, fn_cd, fn_doc_type, bc_cd, cb_sts, io_sts, sts, bc_book_cd)values('1', '2', '99.7', '002', '4002011', 'C', 'O', 'Y', '02');
insert into BCARTransform(pb_cmp_cd, fn_pay_cd, fn_cd, fn_doc_type, bc_cd, cb_sts, io_sts, sts, bc_book_cd)values('1', '2', '99.8', '002', '4002011', 'C', 'O', 'Y', '02');



select * from fnt_op_keep where pb_cmp_cd='1' and op_hn='2013031855' and op_vt_date='2017-04-18'

select * from syscat.views where viewname='V_DRUG_EXCEPT1_DEPART'

CREATE view v_drug_except1_depart
    (
        pb_cmp_cd,
        op_vt_date,
        op_vt_no,
        op_asgn_date,
        op_asgn_no,
        FN_DOC_NO,
        FN_DOC_TYPE,
        OP_HN,
        op_hn_local,
        PTNAME,
        fn_pay_cd2,
        fn_cd,
        fn_pay,
        dr_cd,
        DR_Name,
        pay5per,
        Depart
    ) AS
SELECT
    c.pb_cmp_cd,
    c.op_vt_date,
    c.op_vt_no ,
    c.op_asgn_date,
    c.op_asgn_no ,
    a.FN_DOC_NO,
    a.FN_DOC_TYPE,
    a.OP_HN,
    f.op_hn_local,
    g.pb_pfx_des||' '||g.op_name||'  '||g.op_sname AS PTNAME,
    e.fn_pay_cd2,
    a.fn_cd,
    sum(a.fn_pay) AS fn_pay,
    c.dr_cd,
    GETUSERDR(c.pb_cmp_cd, c.dr_cd) AS DR_Name,
    (sum(a.fn_pay)*5)/100 AS pay5per,
    i.pb_dep_des as Depart
FROM FNT_RECEPT_DETAIL_OPD a
LEFT JOIN
    FNT_OP_KEEP b ON(a.PB_CMP_CD=b.pb_cmp_cd
    AND a.OP_VT_NO=b.op_vt_no
    AND a.OP_HN=b.op_hn
    AND a.OP_VT_date=b.op_vt_date
    AND a.OP_asgn_NO=b.OP_asgn_NO
    AND a.OP_asgn_date=b.op_asgn_date
    AND b.recno=a.ref_rec_no)
LEFT JOIN
    FNT_RECEPT_HEAD z ON(z.PB_CMP_CD=a.pb_cmp_cd and z.fn_doc_no=a.fn_doc_no and z.fn_doc_type=a.fn_doc_type)
LEFT JOIN
    OPT_ASSIGN c ON(a.PB_CMP_CD=c.pb_cmp_cd
    AND a.OP_VT_NO=c.op_vt_no
    AND a.OP_HN=c.op_hn
    AND a.OP_VT_date=c.op_vt_date
    AND a.OP_asgn_NO=c.OP_asgn_NO
    AND a.OP_asgn_date=c.op_asgn_date)
LEFT JOIN
    opm_pt_local f ON a.pb_cmp_cd=f.pb_cmp_cd
    AND a.OP_HN=f.OP_HN
LEFT JOIN
    opm_pt g ON a.OP_HN=g.OP_HN
left join pbm_depart i on(b.pb_dep_cmp_cd=i.pb_dep_cmp_cd and b.pb_dep_cd=i.pb_dep_cd),
    phm_drug d,
    fnm_pay e
WHERE b.pb_req_cd= d.ph_drug_cd
    AND c.fn_pay_cd= e.fn_pay_cd
    AND a.fn_doc_type='001'
    AND b.pb_modu_cd='PHAR'
    AND e.fn_pay_cd2='U'
    AND a.fn_cd='110301'
    AND a.FN_STS=''
--    and a.pb_cmp_cd ='1' and a.OP_VT_DATE between '2015-08-05' and '2015-08-05' --    AND a.pb_cmp_cd='1'
    --    AND c.op_asgn_date BETWEEN '2014-09-01' AND '2014-09-15'
GROUP BY c.pb_cmp_cd,
    c.dr_cd,
    c.op_vt_date,
    c.op_vt_no ,
    c.op_asgn_date,
    c.op_asgn_no ,
    a.FN_DOC_NO,
    a.FN_DOC_TYPE,
    f.op_hn_local,
    a.OP_HN,
    g.pb_pfx_des,
    g.op_name,
    g.op_sname,
    e.fn_pay_cd2,
    a.fn_cd,
    i.pb_dep_des
--order by i.pb_dep_des, a.FN_DOC_NO



CREATE view v_drug_except1_depart
    (
        pb_cmp_cd,
        op_vt_date,
        op_vt_no,
        op_asgn_date,
        op_asgn_no,
        FN_DOC_NO,
        FN_DOC_TYPE,
        OP_HN,
        op_hn_local,
        PTNAME,
        fn_pay_cd2,
        fn_cd,
        fn_pay,
        dr_cd,
        DR_Name,
        pay5per,
        Depart
    ) AS
SELECT
    c.pb_cmp_cd,
    c.op_vt_date,
    c.op_vt_no ,
    c.op_asgn_date,
    c.op_asgn_no ,
    a.FN_DOC_NO,
    a.FN_DOC_TYPE,
    z.OP_HN,
    f.op_hn_local,
    g.pb_pfx_des||' '||g.op_name||'  '||g.op_sname AS PTNAME,
    e.fn_pay_cd2,
    a.fn_cd,
    sum(a.fn_pay) AS fn_pay,
    c.dr_cd,
    GETUSERDR(c.pb_cmp_cd, c.dr_cd) AS DR_Name,
    (sum(a.fn_pay)*5)/100 AS pay5per,
    i.pb_dep_des as Depart
FROM FNT_RECEPT_DETAIL a
LEFT JOIN
    FNT_RECEPT_HEAD z ON(z.PB_CMP_CD=a.pb_cmp_cd and z.fn_doc_no=a.fn_doc_no and z.fn_doc_type=a.fn_doc_type)
LEFT JOIN
    OPT_ASSIGN c ON(z.PB_CMP_CD=c.pb_cmp_cd
    AND z.OP_VT_NO=c.op_vt_no
    AND z.OP_HN=c.op_hn
    AND z.OP_VT_date=c.op_vt_date
    AND z.OP_asgn_NO=c.OP_asgn_NO
    AND z.OP_asgn_date=c.op_asgn_date)
LEFT JOIN
    opm_pt_local f ON a.pb_cmp_cd=f.pb_cmp_cd
    AND z.OP_HN=f.OP_HN
LEFT JOIN
    opm_pt g ON z.OP_HN=g.OP_HN
left join pbm_depart i on(c.pb_dep_cmp_cd=i.pb_dep_cmp_cd and c.pb_dep_cd=i.pb_dep_cd),
    phm_drug d,
    fnm_pay e
WHERE
    c.fn_pay_cd= e.fn_pay_cd
    AND a.fn_doc_type='001'
    AND b.pb_modu_cd='PHAR'
    AND e.fn_pay_cd2='U'
    AND a.fn_cd='110301'
    AND a.FN_STS=''
--    and a.pb_cmp_cd ='1' and a.OP_VT_DATE between '2015-08-05' and '2015-08-05' --    AND a.pb_cmp_cd='1'
    --    AND c.op_asgn_date BETWEEN '2014-09-01' AND '2014-09-15'
GROUP BY z.pb_cmp_cd,
    c.dr_cd,
    c.op_vt_date,
    c.op_vt_no ,
    c.op_asgn_date,
    c.op_asgn_no ,
    a.FN_DOC_NO,
    a.FN_DOC_TYPE,
    f.op_hn_local,
    z.OP_HN,
    g.pb_pfx_des,
    g.op_name,
    g.op_sname,
    e.fn_pay_cd2,
    a.fn_cd,
    i.pb_dep_des
--order by i.pb_dep_des, a.FN_DOC_NO



SELECT
    *
FROM v_drug_except1_depart
WHERE pb_cmp_cd ='1'
    AND OP_VT_DATE BETWEEN '2017-04-18 00:00:00' AND '2017-04-19 00:00:00' and op_hn_local='2013011486'
ORDER BY Depart,
    pb_cmp_cd,
    op_vt_date,
    op_vt_no,
    op_asgn_date,
    op_asgn_no
    
    
select * from FNT_RECEPT_DETAIL_OPD where pb_cmp_cd='1' and op_vt_date='2017-04-18' and op_vt_no=1235 and op_hn='2013031855'

select * from FNT_OP_KEEP where recno=38508780
    
select * from FNT_RECEPT_DETAIL

select * from OPT_ASSIGN where pb_cmp_cd='1' and op_vt_date='2017-04-18' and op_vt_no=1235 and op_hn='2013031855'

select * from FNT_RECEPT_HEAD where pb_cmp_cd='1' and op_vt_date='2017-04-18' and op_vt_no=1235 and op_hn='2013031855'

select * from fnm_pay where fn_pay_cd='Í'

select * from syscat.views where viewname='V_DRUG_EXCEPT1_DOCTOR'

drop view v_drug_except1_depart;

CREATE view v_drug_except1_depart
    (
        pb_cmp_cd,
        op_vt_date,
        op_vt_no,
        op_asgn_date,
        op_asgn_no,
        FN_DOC_NO,
        FN_DOC_TYPE,
        OP_HN,
        op_hn_local,
        PTNAME,
        fn_pay_cd2,
        fn_cd,
        fn_pay,
        dr_cd,
        DR_Name,
        pay5per,
        Depart
    ) AS
SELECT
    c.pb_cmp_cd,
    c.op_vt_date,
    c.op_vt_no ,
    c.op_asgn_date,
    c.op_asgn_no ,
    a.FN_DOC_NO,
    a.FN_DOC_TYPE,
    a.OP_HN,
    f.op_hn_local,
    g.pb_pfx_des||' '||g.op_name||'  '||g.op_sname AS PTNAME,
    e.fn_pay_cd2,
    a.fn_cd,
    sum(a.fn_pay) AS fn_pay,
    c.dr_cd,
    GETUSERDR(c.pb_cmp_cd, c.dr_cd) AS DR_Name,
    (sum(a.fn_pay)*5)/100 AS pay5per,
    i.pb_dep_des as Depart
FROM FNT_RECEPT_DETAIL_OPD a
LEFT JOIN
    FNT_OP_KEEP b ON(a.PB_CMP_CD=b.pb_cmp_cd
    AND a.OP_VT_NO=b.op_vt_no
    AND a.OP_HN=b.op_hn
    AND a.OP_VT_date=b.op_vt_date
    AND a.OP_asgn_NO=b.OP_asgn_NO
    AND a.OP_asgn_date=b.op_asgn_date
    AND b.recno=a.ref_rec_no)
LEFT JOIN
    FNT_RECEPT_HEAD z ON(z.PB_CMP_CD=a.pb_cmp_cd and z.fn_doc_no=a.fn_doc_no and z.fn_doc_type=a.fn_doc_type)
LEFT JOIN
    OPT_ASSIGN c ON(a.PB_CMP_CD=c.pb_cmp_cd
    AND a.OP_VT_NO=c.op_vt_no
    AND a.OP_HN=c.op_hn
    AND a.OP_VT_date=c.op_vt_date
    AND a.OP_asgn_NO=c.OP_asgn_NO
    AND a.OP_asgn_date=c.op_asgn_date)
LEFT JOIN
    opm_pt_local f ON a.pb_cmp_cd=f.pb_cmp_cd
    AND a.OP_HN=f.OP_HN
LEFT JOIN
    opm_pt g ON a.OP_HN=g.OP_HN
left join pbm_depart i on(b.pb_dep_cmp_cd=i.pb_dep_cmp_cd and b.pb_dep_cd=i.pb_dep_cd),
    phm_drug d,
    fnm_pay e
WHERE b.pb_req_cd= d.ph_drug_cd
    AND z.fn_pay_cd= e.fn_pay_cd
    AND a.fn_doc_type='001'
    AND b.pb_modu_cd='PHAR'
    AND e.fn_pay_cd2='U'
    AND a.fn_cd='110301'
    AND a.FN_STS=''
--    and a.pb_cmp_cd ='1' and a.OP_VT_DATE between '2015-08-05' and '2015-08-05' --    AND a.pb_cmp_cd='1'
    --    AND c.op_asgn_date BETWEEN '2014-09-01' AND '2014-09-15'
GROUP BY c.pb_cmp_cd,
    c.dr_cd,
    c.op_vt_date,
    c.op_vt_no ,
    c.op_asgn_date,
    c.op_asgn_no ,
    a.FN_DOC_NO,
    a.FN_DOC_TYPE,
    f.op_hn_local,
    a.OP_HN,
    g.pb_pfx_des,
    g.op_name,
    g.op_sname,
    e.fn_pay_cd2,
    a.fn_cd,
    i.pb_dep_des
--order by i.pb_dep_des, a.FN_DOC_NO


drop view v_drug_except1_doctor;

CREATE view v_drug_except1_doctor
    (
        pb_cmp_cd,
        op_vt_date,
        op_vt_no,
        op_asgn_date,
        op_asgn_no,
        FN_DOC_NO,
        FN_DOC_TYPE,
        OP_HN,
        op_hn_local,
        PTNAME,
        fn_pay_cd2,
        fn_cd,
        fn_pay,
        dr_cd,
        DR_Name,
        pay5per,
        Depart
    ) AS
SELECT
    c.pb_cmp_cd,
    c.op_vt_date,
    c.op_vt_no ,
    c.op_asgn_date,
    c.op_asgn_no ,
    a.FN_DOC_NO,
    a.FN_DOC_TYPE,
    a.OP_HN,
    f.op_hn_local,
    g.pb_pfx_des||' '||g.op_name||'  '||g.op_sname AS PTNAME,
    e.fn_pay_cd2,
    a.fn_cd,
    sum(a.fn_pay) AS fn_pay,
    c.dr_cd,
    GETUSERDR(c.pb_cmp_cd, c.dr_cd) AS DR_Name,
    (sum(a.fn_pay)*5)/100 AS pay5per,
    i.pb_dep_des as Depart
FROM FNT_RECEPT_DETAIL_OPD a
LEFT JOIN
    FNT_OP_KEEP b ON(a.PB_CMP_CD=b.pb_cmp_cd
    AND a.OP_VT_NO=b.op_vt_no
    AND a.OP_HN=b.op_hn
    AND a.OP_VT_date=b.op_vt_date
    AND a.OP_asgn_NO=b.OP_asgn_NO
    AND a.OP_asgn_date=b.op_asgn_date
    AND b.recno=a.ref_rec_no)
LEFT JOIN
    FNT_RECEPT_HEAD z ON(z.PB_CMP_CD=a.pb_cmp_cd and z.fn_doc_no=a.fn_doc_no and z.fn_doc_type=a.fn_doc_type)
LEFT JOIN
    OPT_ASSIGN c ON(a.PB_CMP_CD=c.pb_cmp_cd
    AND a.OP_VT_NO=c.op_vt_no
    AND a.OP_HN=c.op_hn
    AND a.OP_VT_date=c.op_vt_date
    AND a.OP_asgn_NO=c.OP_asgn_NO
    AND a.OP_asgn_date=c.op_asgn_date)
LEFT JOIN
    opm_pt_local f ON a.pb_cmp_cd=f.pb_cmp_cd
    AND a.OP_HN=f.OP_HN
LEFT JOIN
    opm_pt g ON a.OP_HN=g.OP_HN
left join pbm_depart i on(b.pb_dep_cmp_cd=i.pb_dep_cmp_cd and b.pb_dep_cd=i.pb_dep_cd),
    phm_drug d,
    fnm_pay e
WHERE b.pb_req_cd= d.ph_drug_cd
    AND z.fn_pay_cd= e.fn_pay_cd
    AND a.fn_doc_type='001'
    AND b.pb_modu_cd='PHAR'
    AND e.fn_pay_cd2='U'
    AND a.fn_cd='110301'
    AND a.FN_STS=''
--    and a.pb_cmp_cd ='1' and a.OP_VT_DATE between '2015-08-05' and '2015-08-05' --    AND a.pb_cmp_cd='1'
    --    AND c.op_asgn_date BETWEEN '2014-09-01' AND '2014-09-15'
GROUP BY c.pb_cmp_cd,
    c.dr_cd,
    c.op_vt_date,
    c.op_vt_no ,
    c.op_asgn_date,
    c.op_asgn_no ,
    a.FN_DOC_NO,
    a.FN_DOC_TYPE,
    f.op_hn_local,
    a.OP_HN,
    g.pb_pfx_des,
    g.op_name,
    g.op_sname,
    e.fn_pay_cd2,
    a.fn_cd,
    i.pb_dep_des
--order by i.pb_dep_des, a.FN_DOC_NO
