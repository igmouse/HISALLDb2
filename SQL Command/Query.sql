drop table m_query;
drop table t_query;

create table m_query
(
       id             int  generated always as identity (start with 1, increment by 1, cache 20) primary key,
       query       varchar(250) not null,
       order_id       int not null,
       create_now     timestamp default current timestamp
);

insert into m_query(query, order_id)values('1. ความสะดวกรวดเร็วในการแก้ไขปัญหา', 1);
insert into m_query(query, order_id)values('2. ให้บริการได้ครบและตรงกับความต้องการ', 2);
insert into m_query(query, order_id)values('3. มีความเข้าใจและมีความสามารถในการแก้ไขปัญหา', 3);
insert into m_query(query, order_id)values('4. ความพึงพอใจในด้านการบริการแก้ไขปัญหาต่าง ๆ', 4);


create table t_query
(
       id             int  generated always as identity (start with 1, increment by 1, cache 20) primary key,
       ticketid       int  not null,
       subject        varchar(250) not null,
       attp_date      date not null,
       decision1      int null default 0,
       decision2      int null default 0,
       decision3      int null default 0,
       decision4      int null default 0,
       ip_addr        varchar(50) default '',
       create_datetime timestamp default current timestamp
);

create index pk_t_query1 on t_query(ticketid);

select * from t_query where attp_date between '2011-10-01' and '2011-10-30'

AGV

select count(*), sum(Decision1), sum(Decision2), sum(Decision3), sum(Decision4)  from T_QUERY


insert into t_query (ID, TICKETID, SUBJECT, ATTP_DATE, DECISION1, DECISION2, DECISION3, DECISION4, IP_ADDR, CREATE_DATETIME)
values (1, 123, 'abc', 19/10/2011, 2, 3, 1, 4, '127.0.0.1', 19/10/2011 16'||chr(58)||'35'||chr(58)||'05);
insert into t_query (ID, TICKETID, SUBJECT, ATTP_DATE, DECISION1, DECISION2, DECISION3, DECISION4, IP_ADDR, CREATE_DATETIME)
values (2, 124, 'abc', 19/10/2011, 1, 3, 2, 2, '127.0.0.1', 19/10/2011 17'||chr(58)||'05'||chr(58)||'37);
insert into t_query (ID, TICKETID, SUBJECT, ATTP_DATE, DECISION1, DECISION2, DECISION3, DECISION4, IP_ADDR, CREATE_DATETIME)
values (3, 143, 'abvcvc', 19/10/2011, 1, 2, 1, 4, '127.0.0.1', 19/10/2011 17'||chr(58)||'07'||chr(58)||'43);
insert into t_query (ID, TICKETID, SUBJECT, ATTP_DATE, DECISION1, DECISION2, DECISION3, DECISION4, IP_ADDR, CREATE_DATETIME)
values (4, 125, 'CHANA JANPHO', 19/10/2011, 1, 3, 4, 3, '127.0.0.1', 19/10/2011 17'||chr(58)||'24'||chr(58)||'57);
insert into t_query (ID, TICKETID, SUBJECT, ATTP_DATE, DECISION1, DECISION2, DECISION3, DECISION4, IP_ADDR, CREATE_DATETIME)
values (5, 127, 'abc', 19/10/2011, 2, 3, 2, 4, '127.0.0.1', 19/10/2011 17'||chr(58)||'47'||chr(58)||'01);
insert into t_query (ID, TICKETID, SUBJECT, ATTP_DATE, DECISION1, DECISION2, DECISION3, DECISION4, IP_ADDR, CREATE_DATETIME)
values (6, 130, 'abc', 19/10/2011, 1, 2, 4, 3, '127.0.0.1', 19/10/2011 17'||chr(58)||'52'||chr(58)||'07);
insert into t_query (ID, TICKETID, SUBJECT, ATTP_DATE, DECISION1, DECISION2, DECISION3, DECISION4, IP_ADDR, CREATE_DATETIME)
values (7, 131, 'abc', 19/10/2011, 1, 3, 4, 3, '127.0.0.1', 19/10/2011 18'||chr(58)||'11'||chr(58)||'01);
insert into t_query (ID, TICKETID, SUBJECT, ATTP_DATE, DECISION1, DECISION2, DECISION3, DECISION4, IP_ADDR, CREATE_DATETIME)
values (21, 1, '1', 01/10/2011, 1, 2, 3, 4, null, 21/10/2011 14'||chr(58)||'05'||chr(58)||'40);
insert into t_query (ID, TICKETID, SUBJECT, ATTP_DATE, DECISION1, DECISION2, DECISION3, DECISION4, IP_ADDR, CREATE_DATETIME)
values (22, 2, '2', 02/10/2011, 2, 2, 2, 2, null, 21/10/2011 14'||chr(58)||'06'||chr(58)||'25);
insert into t_query (ID, TICKETID, SUBJECT, ATTP_DATE, DECISION1, DECISION2, DECISION3, DECISION4, IP_ADDR, CREATE_DATETIME)
values (23, 3, '3', 03/10/2011, 3, 3, 3, 3, null, 21/10/2011 14'||chr(58)||'06'||chr(58)||'40);
insert into t_query (ID, TICKETID, SUBJECT, ATTP_DATE, DECISION1, DECISION2, DECISION3, DECISION4, IP_ADDR, CREATE_DATETIME)
values (24, 4, '4', 04/10/2011, 4, 4, 4, 4, null, 21/10/2011 14'||chr(58)||'06'||chr(58)||'54);
insert into t_query (ID, TICKETID, SUBJECT, ATTP_DATE, DECISION1, DECISION2, DECISION3, DECISION4, IP_ADDR, CREATE_DATETIME)
values (25, 5, '5', 05/10/2011, 1, 1, 1, 1, null, 21/10/2011 14'||chr(58)||'07'||chr(58)||'10);
insert into t_query (ID, TICKETID, SUBJECT, ATTP_DATE, DECISION1, DECISION2, DECISION3, DECISION4, IP_ADDR, CREATE_DATETIME)
values (26, 6, '6', 06/10/2011, 2, 2, 2, 2, null, 21/10/2011 14'||chr(58)||'07'||chr(58)||'24);
insert into t_query (ID, TICKETID, SUBJECT, ATTP_DATE, DECISION1, DECISION2, DECISION3, DECISION4, IP_ADDR, CREATE_DATETIME)
values (27, 7, '7', 07/10/2011, 3, 3, 3, 3, null, 21/10/2011 14'||chr(58)||'07'||chr(58)||'38);
insert into t_query (ID, TICKETID, SUBJECT, ATTP_DATE, DECISION1, DECISION2, DECISION3, DECISION4, IP_ADDR, CREATE_DATETIME)
values (28, 8, '8', 08/10/2011, 4, 4, 4, 4, null, 21/10/2011 14'||chr(58)||'08'||chr(58)||'11);
insert into t_query (ID, TICKETID, SUBJECT, ATTP_DATE, DECISION1, DECISION2, DECISION3, DECISION4, IP_ADDR, CREATE_DATETIME)
values (29, 9, '9', 09/10/2011, 1, 1, 1, 2, null, 21/10/2011 14'||chr(58)||'08'||chr(58)||'31);
insert into t_query (ID, TICKETID, SUBJECT, ATTP_DATE, DECISION1, DECISION2, DECISION3, DECISION4, IP_ADDR, CREATE_DATETIME)
values (30, 10, '10', 10/10/2011, 1, 1, 2, 2, null, 21/10/2011 14'||chr(58)||'08'||chr(58)||'42);
insert into t_query (ID, TICKETID, SUBJECT, ATTP_DATE, DECISION1, DECISION2, DECISION3, DECISION4, IP_ADDR, CREATE_DATETIME)
values (31, 11, '11', 11/10/2011, 1, 2, 2, 2, null, 21/10/2011 14'||chr(58)||'08'||chr(58)||'53);
insert into t_query (ID, TICKETID, SUBJECT, ATTP_DATE, DECISION1, DECISION2, DECISION3, DECISION4, IP_ADDR, CREATE_DATETIME)
values (32, 12, '12', 12/10/2011, 2, 2, 2, 2, null, 21/10/2011 14'||chr(58)||'09'||chr(58)||'10);
insert into t_query (ID, TICKETID, SUBJECT, ATTP_DATE, DECISION1, DECISION2, DECISION3, DECISION4, IP_ADDR, CREATE_DATETIME)
values (33, 13, '13', 13/10/2011, 3, 1, 1, 1, null, 21/10/2011 14'||chr(58)||'09'||chr(58)||'28);
insert into t_query (ID, TICKETID, SUBJECT, ATTP_DATE, DECISION1, DECISION2, DECISION3, DECISION4, IP_ADDR, CREATE_DATETIME)
values (34, 14, '14', 14/10/2011, 3, 1, 2, 1, null, 21/10/2011 14'||chr(58)||'09'||chr(58)||'51);
insert into t_query (ID, TICKETID, SUBJECT, ATTP_DATE, DECISION1, DECISION2, DECISION3, DECISION4, IP_ADDR, CREATE_DATETIME)
values (35, 15, '15', 15/10/2011, 3, 1, 2, 3, null, 21/10/2011 14'||chr(58)||'10'||chr(58)||'07);
insert into t_query (ID, TICKETID, SUBJECT, ATTP_DATE, DECISION1, DECISION2, DECISION3, DECISION4, IP_ADDR, CREATE_DATETIME)
values (36, 16, '16', 16/10/2011, 3, 2, 2, 3, null, 21/10/2011 14'||chr(58)||'10'||chr(58)||'21);
insert into t_query (ID, TICKETID, SUBJECT, ATTP_DATE, DECISION1, DECISION2, DECISION3, DECISION4, IP_ADDR, CREATE_DATETIME)
values (37, 16, '16', 16/10/2011, 3, 2, 2, 3, null, 21/10/2011 14'||chr(58)||'10'||chr(58)||'23);
insert into t_query (ID, TICKETID, SUBJECT, ATTP_DATE, DECISION1, DECISION2, DECISION3, DECISION4, IP_ADDR, CREATE_DATETIME)
values (38, 17, '17', 17/10/2011, 3, 4, 1, 1, null, 21/10/2011 14'||chr(58)||'10'||chr(58)||'45);
insert into t_query (ID, TICKETID, SUBJECT, ATTP_DATE, DECISION1, DECISION2, DECISION3, DECISION4, IP_ADDR, CREATE_DATETIME)
values (39, 18, '18', 18/10/2011, 3, 4, 1, 2, null, 21/10/2011 14'||chr(58)||'10'||chr(58)||'57);
insert into t_query (ID, TICKETID, SUBJECT, ATTP_DATE, DECISION1, DECISION2, DECISION3, DECISION4, IP_ADDR, CREATE_DATETIME)
values (40, 19, '19', 19/10/2011, 3, 4, 1, 3, null, 21/10/2011 14'||chr(58)||'11'||chr(58)||'15);
insert into t_query (ID, TICKETID, SUBJECT, ATTP_DATE, DECISION1, DECISION2, DECISION3, DECISION4, IP_ADDR, CREATE_DATETIME)
values (41, 20, '20', 20/10/2011, 3, 4, 1, 4, null, 21/10/2011 14'||chr(58)||'11'||chr(58)||'29);
insert into t_query (ID, TICKETID, SUBJECT, ATTP_DATE, DECISION1, DECISION2, DECISION3, DECISION4, IP_ADDR, CREATE_DATETIME)
values (42, 21, '1', 21/10/2011, 4, 4, 1, 4, null, 21/10/2011 14'||chr(58)||'12'||chr(58)||'10);
insert into t_query (ID, TICKETID, SUBJECT, ATTP_DATE, DECISION1, DECISION2, DECISION3, DECISION4, IP_ADDR, CREATE_DATETIME)
values (43, 21, '2', 21/10/2011, 4, 4, 4, 4, null, 21/10/2011 14'||chr(58)||'12'||chr(58)||'20);
insert into t_query (ID, TICKETID, SUBJECT, ATTP_DATE, DECISION1, DECISION2, DECISION3, DECISION4, IP_ADDR, CREATE_DATETIME)
values (44, 21, '3', 21/10/2011, 4, 3, 2, 1, null, 21/10/2011 14'||chr(58)||'12'||chr(58)||'41);
insert into t_query (ID, TICKETID, SUBJECT, ATTP_DATE, DECISION1, DECISION2, DECISION3, DECISION4, IP_ADDR, CREATE_DATETIME)
values (45, 21, '4', 21/10/2011, 4, 3, 2, 2, null, 21/10/2011 14'||chr(58)||'12'||chr(58)||'45);
insert into t_query (ID, TICKETID, SUBJECT, ATTP_DATE, DECISION1, DECISION2, DECISION3, DECISION4, IP_ADDR, CREATE_DATETIME)
values (46, 21, '5', 21/10/2011, 4, 3, 3, 2, null, 21/10/2011 14'||chr(58)||'12'||chr(58)||'49);
insert into t_query (ID, TICKETID, SUBJECT, ATTP_DATE, DECISION1, DECISION2, DECISION3, DECISION4, IP_ADDR, CREATE_DATETIME)
values (47, 21, '6', 21/10/2011, 4, 1, 3, 2, null, 21/10/2011 14'||chr(58)||'12'||chr(58)||'54);
insert into t_query (ID, TICKETID, SUBJECT, ATTP_DATE, DECISION1, DECISION2, DECISION3, DECISION4, IP_ADDR, CREATE_DATETIME)
values (48, 21, '21', 21/10/2011, 4, 1, 3, 3, null, 21/10/2011 14'||chr(58)||'12'||chr(58)||'57);
insert into t_query (ID, TICKETID, SUBJECT, ATTP_DATE, DECISION1, DECISION2, DECISION3, DECISION4, IP_ADDR, CREATE_DATETIME)
values (49, 1, '2', 01/10/2011, 4, 1, 3, 2, null, 21/10/2011 14'||chr(58)||'14'||chr(58)||'20);

