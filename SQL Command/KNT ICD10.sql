drop table pbm_icd10_group;

create table pbm_icd10_group
(
       ID    bigint GENERATED ALWAYS AS IDENTITY(START WITH 1, INCREMENT BY 1, NO CACHE) primary key,
       pb_icd10_grp_cd varchar(20) not null,
       pb_icd10_grp_des varchar(255) not null,
       pb_user_create varchar(20) not null,
       pb_user_last varchar(20) not null,
       pb_user_now varchar(20) not null,
       pb_now timestamp default current timestamp
)

create unique index pbm_icd10_grp_pk1 on pbm_icd10_group(pb_icd10_grp_cd)

insert into pbm_icd10_group(pb_icd10_grp_cd, pb_icd10_grp_des, pb_user_create, pb_user_last, pb_user_now)values
('001', 'โรคติดเชื้อและโรคปรสิตบางโรค', 'ADMIN', 'ADMIN', 'ADMIN');

insert into pbm_icd10_group(pb_icd10_grp_cd, pb_icd10_grp_des, pb_user_create, pb_user_last, pb_user_now)values
('002', 'เนื้องอก', 'ADMIN', 'ADMIN', 'ADMIN');

insert into pbm_icd10_group(pb_icd10_grp_cd, pb_icd10_grp_des, pb_user_create, pb_user_last, pb_user_now)values
('003', 'โรคของเลือดและอวัยวะสร้างเลือดและความผิดปกติบางอย่างของกลไกภูมิคุ้มกัน', 'ADMIN', 'ADMIN', 'ADMIN');

insert into pbm_icd10_group(pb_icd10_grp_cd, pb_icd10_grp_des, pb_user_create, pb_user_last, pb_user_now)values
('004', 'โรคต่อมไร้ท่อ โภชนาการและเมตะบอลิซึม', 'ADMIN', 'ADMIN', 'ADMIN');

insert into pbm_icd10_group(pb_icd10_grp_cd, pb_icd10_grp_des, pb_user_create, pb_user_last, pb_user_now)values
('005', 'ความผิดปกติทางจิตและพฤติกรรม', 'ADMIN', 'ADMIN', 'ADMIN')  ;

insert into pbm_icd10_group(pb_icd10_grp_cd, pb_icd10_grp_des, pb_user_create, pb_user_last, pb_user_now)values
('006', 'โรคของระบบประสาท', 'ADMIN', 'ADMIN', 'ADMIN')  ;

insert into pbm_icd10_group(pb_icd10_grp_cd, pb_icd10_grp_des, pb_user_create, pb_user_last, pb_user_now)values
('007', 'โรคของตาและอวัยวะเคียงลูกตา', 'ADMIN', 'ADMIN', 'ADMIN');

insert into pbm_icd10_group(pb_icd10_grp_cd, pb_icd10_grp_des, pb_user_create, pb_user_last, pb_user_now)values
('008', 'โรคของหูและปุ่มกระดูกกกหู', 'ADMIN', 'ADMIN', 'ADMIN');

insert into pbm_icd10_group(pb_icd10_grp_cd, pb_icd10_grp_des, pb_user_create, pb_user_last, pb_user_now)values
('009', 'โรคของระบบไหลเวียนโลหิต', 'ADMIN', 'ADMIN', 'ADMIN');

insert into pbm_icd10_group(pb_icd10_grp_cd, pb_icd10_grp_des, pb_user_create, pb_user_last, pb_user_now)values
('010', 'โรคของระบบหายใจ', 'ADMIN', 'ADMIN', 'ADMIN');

insert into pbm_icd10_group(pb_icd10_grp_cd, pb_icd10_grp_des, pb_user_create, pb_user_last, pb_user_now)values
('011', 'โรคของระบบย่อยอาหาร', 'ADMIN', 'ADMIN', 'ADMIN');

insert into pbm_icd10_group(pb_icd10_grp_cd, pb_icd10_grp_des, pb_user_create, pb_user_last, pb_user_now)values
('012', 'โรคของผิวหนังและเนื้อเยื้อใต้ผิวหนัง', 'ADMIN', 'ADMIN', 'ADMIN');

insert into pbm_icd10_group(pb_icd10_grp_cd, pb_icd10_grp_des, pb_user_create, pb_user_last, pb_user_now)values
('013', 'โรคของระบบกล้ามเนื้อโครงร่างและเนื้อเยื่อเกี่ยวพัน', 'ADMIN', 'ADMIN', 'ADMIN');

insert into pbm_icd10_group(pb_icd10_grp_cd, pb_icd10_grp_des, pb_user_create, pb_user_last, pb_user_now)values
('014', 'โรคของระบบสืบพันธุ์และระบบปัสสาวะ', 'ADMIN', 'ADMIN', 'ADMIN');

insert into pbm_icd10_group(pb_icd10_grp_cd, pb_icd10_grp_des, pb_user_create, pb_user_last, pb_user_now)values
('015', 'การตั้งครรภ์ การคลอดและระยะหลังคลอด', 'ADMIN', 'ADMIN', 'ADMIN');

insert into pbm_icd10_group(pb_icd10_grp_cd, pb_icd10_grp_des, pb_user_create, pb_user_last, pb_user_now)values
('016', 'ภาวะบางอย่างที่เริ่มต้นในระยะปริกำเนิด', 'ADMIN', 'ADMIN', 'ADMIN');

insert into pbm_icd10_group(pb_icd10_grp_cd, pb_icd10_grp_des, pb_user_create, pb_user_last, pb_user_now)values
('017', 'รูปผิดปกติแต่กำเนิด รูปพิการและความผิดปกติของโครโมโซม', 'ADMIN', 'ADMIN', 'ADMIN');

insert into pbm_icd10_group(pb_icd10_grp_cd, pb_icd10_grp_des, pb_user_create, pb_user_last, pb_user_now)values
('018', 'อาการ อาการแสดงและความผิดปกติที่พบจากการตรวจทางคลินิกและทางห้องปฎิบัติการมิได้จำแนกไว้ที่ใด', 'ADMIN', 'ADMIN', 'ADMIN')

insert into pbm_icd10_group(pb_icd10_grp_cd, pb_icd10_grp_des, pb_user_create, pb_user_last, pb_user_now)values
('019', 'การบาดเจ็บ การเป็นพิษและผมสืบเนื่องบ้างอย่างของสาเหตุภายนอก', 'ADMIN', 'ADMIN', 'ADMIN');

insert into pbm_icd10_group(pb_icd10_grp_cd, pb_icd10_grp_des, pb_user_create, pb_user_last, pb_user_now)values
('020', 'สาเหตุภายนอกของการเจ็บป่วยและการตาย', 'ADMIN', 'ADMIN', 'ADMIN');

insert into pbm_icd10_group(pb_icd10_grp_cd, pb_icd10_grp_des, pb_user_create, pb_user_last, pb_user_now)values
('021', 'ปัจจัยที่มีผมต่อสถานะสุขภาพและการรับบริการสุขภาพ', 'ADMIN', 'ADMIN', 'ADMIN');

insert into pbm_icd10_group(pb_icd10_grp_cd, pb_icd10_grp_des, pb_user_create, pb_user_last, pb_user_now)values
('022', 'รหัสเพื่อวัตถุประสงค์พิเศษ', 'ADMIN', 'ADMIN', 'ADMIN');

select * from pbm_icd10

alter table pbm_icd10 add pb_icd10_grp_cd varchar(20) default ''

create index  pbm_icd10_grp_pk1 add pbm_icd10(pb_icd10_cd, pb_icd10_grp_cd);

select * from pbm_icd10 where pb_icd10_cd like 'D%' ;
or pb_icd10_cd like 'B%'


select * from pbm_icd10 where pb_icd10_cd like 'D5%'  or pb_icd10_cd like 'D6%'  or pb_icd10_cd like 'D7%' or pb_icd10_cd like 'D8%'

--update pbm_icd10 set pb_icd10_grp_cd='001' where pb_icd10_cd like 'A%' or pb_icd10_cd like 'B%'

--update pbm_icd10 set pb_icd10_grp_cd='002' where pb_icd10_cd like 'C%' or pb_icd10_cd like 'D%'

--update pbm_icd10 set pb_icd10_grp_cd='003' where pb_icd10_cd like 'D5%'  or pb_icd10_cd like 'D6%'  or pb_icd10_cd like 'D7%' or pb_icd10_cd like 'D8%'

--update pbm_icd10 set pb_icd10_grp_cd='004' where pb_icd10_cd like 'E%'

--update pbm_icd10 set pb_icd10_grp_cd='005' where pb_icd10_cd like 'F%'

--update pbm_icd10 set pb_icd10_grp_cd='006' where pb_icd10_cd like 'G%'

--update pbm_icd10 set pb_icd10_grp_cd='007' where pb_icd10_cd like 'H%'

--update pbm_icd10 set pb_icd10_grp_cd='008' where pb_icd10_cd like 'H6%' or pb_icd10_cd like 'H7%' or pb_icd10_cd like 'H8%' or pb_icd10_cd like 'H9%'

--update pbm_icd10 set pb_icd10_grp_cd='009' where pb_icd10_cd like 'I%'

--update pbm_icd10 set pb_icd10_grp_cd='010' where pb_icd10_cd like 'J%'

---update pbm_icd10 set pb_icd10_grp_cd='011' where pb_icd10_cd like 'K%'

--update pbm_icd10 set pb_icd10_grp_cd='012' where pb_icd10_cd like 'L%'

--update pbm_icd10 set pb_icd10_grp_cd='013' where pb_icd10_cd like 'M%'

--update pbm_icd10 set pb_icd10_grp_cd='014' where pb_icd10_cd like 'N%'

--update pbm_icd10 set pb_icd10_grp_cd='015' where pb_icd10_cd like 'O%'

--update pbm_icd10 set pb_icd10_grp_cd='016' where pb_icd10_cd like 'P%'

--update pbm_icd10 set pb_icd10_grp_cd='017' where pb_icd10_cd like 'Q%'

--update pbm_icd10 set pb_icd10_grp_cd='018' where pb_icd10_cd like 'R%'

--update pbm_icd10 set pb_icd10_grp_cd='019' where pb_icd10_cd like 'S%' or pb_icd10_cd like 'T%'

--update pbm_icd10 set pb_icd10_grp_cd='020' where pb_icd10_cd like 'V%' or pb_icd10_cd like 'Y%'

--update pbm_icd10 set pb_icd10_grp_cd='021' where pb_icd10_cd like 'Z%'

--Update pbm_icd10 set pb_icd10_grp_cd='022' where pb_icd10_cd like 'U%'

select * from FNT_IP_KEEP where pb_cmp_cd='1' and ip_an='2012000622' and fn_trn_date>='2013-01-25' --500

select count(*) from FNT_IP_KEEP where pb_cmp_cd='1' and ip_an='2012000622' and fn_trn_date>='2013-01-25' and fn_cd='210000'  --420

select count(*) from FNT_IP_KEEP where pb_cmp_cd='1' and ip_an='2012000622' and fn_trn_date>='2013-01-25' and fn_cd='111201' --500




--update  FNT_IP_KEEP set fn_amt=0 where