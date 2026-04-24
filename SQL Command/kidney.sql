create table pbm_kidney_right(
       ID    bigint GENERATED ALWAYS AS IDENTITY(START WITH 1, INCREMENT BY 1, NO CACHE) primary key,
       pb_cd varchar(20) default '',
       pb_des varchar(150) default '',
       pb_status     varchar(20) not null default '',
       pb_user_create varchar(20) not null default '',
       pb_user_last varchar(20) not null default '',
       pb_user_now varchar(20) not null default '',
       pb_now timestamp default current timestamp
);

insert into pbm_kidney_right(pb_cd, pb_des)values('ปกส', 'ประกันสังคม');
insert into pbm_kidney_right(pb_cd, pb_des)values('UC', 'ประกันสุขภาพ');
insert into pbm_kidney_right(pb_cd, pb_des)values('กรม', 'บัญชีกลาง');


create table pbm_kidney_access(
       ID    bigint GENERATED ALWAYS AS IDENTITY(START WITH 1, INCREMENT BY 1, NO CACHE) primary key,
       pb_cd varchar(20) default '',
       pb_des varchar(150) default '',
       pb_status     varchar(20) not null default '',
       pb_user_create varchar(20) not null default '',
       pb_user_last varchar(20) not null default '',
       pb_user_now varchar(20) not null default '',
       pb_now timestamp default current timestamp
);


insert into pbm_kidney_access(pb_cd, pb_des)values('PC', 'PC');
insert into pbm_kidney_access(pb_cd, pb_des)values('AVF', 'AVF');
insert into pbm_kidney_access(pb_cd, pb_des)values('AVG', 'AVG');
insert into pbm_kidney_access(pb_cd, pb_des)values('DLC', 'DLC');


create table pbm_kidney_erythro(
       ID    bigint GENERATED ALWAYS AS IDENTITY(START WITH 1, INCREMENT BY 1, NO CACHE) primary key,
       pb_cd varchar(20) default '',
       pb_des varchar(150) default '',
       pb_status     varchar(20) not null default '',
       pb_user_create varchar(20) not null default '',
       pb_user_last varchar(20) not null default '',
       pb_user_now varchar(20) not null default '',
       pb_now timestamp default current timestamp
);

insert into pbm_kidney_erythro(pb_cd, pb_des)values('Hemax2000', 'Hemax 2,000');
insert into pbm_kidney_erythro(pb_cd, pb_des)values('Hemax4000', 'Hemax 4,000');
insert into pbm_kidney_erythro(pb_cd, pb_des)values('Hypercrit4000', 'Hypercrit 4,000');


drop table pbt_kidney;

create table pbt_kidney
(
       ID    bigint GENERATED ALWAYS AS IDENTITY(START WITH 1, INCREMENT BY 1, NO CACHE) primary key,
       pb_cmp_cd                 varchar(20) default '',
       op_hn                     varchar(20) default '',
       op_vt_date                date,
       op_vt_no                  int,
       op_asgn_date              date,
       op_asgn_no                int,
       pb_kidney_right           varchar(20) default '',
       pb_machine_id             int default 0,
       pb_time_on                time,
       pb_time_off               time,
       pb_body_weight_pre        double default 0,
       pb_body_weight_post       double default 0,
       pb_blood_pressure_pre_h   int default 0,
       pb_blood_pressure_post_h  int default 0,
       pb_blood_pressure_pre_l   int default 0,
       pb_blood_pressure_post_l  int default 0,
       pb_new_dialyzer_h         varchar(20) default '',
       pb_new_dialyzer_l         varchar(20) default '',
       pb_blood_flow_rate        int default 0,
       pb_access                 varchar(20) default '',
       pb_erythro                varchar(20) default '',
       pb_hct                    int default 0,
       pb_count_per_week         varchar(20) default '',
       pb_user_create            varchar(20) not null default '',
       pb_user_last              varchar(20) not null default '',
       pb_user_now               varchar(20) not null default '',
       pb_now                    timestamp default current timestamp
);
