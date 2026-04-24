
select * from fnt_recept_head where pb_cmp_cd='1' and ip_an='2007007362'

select * from fnt_recept_detail where pb_cmp_cd='1' and fn_doc_type='002' and fn_doc_no='2008000265'

update fnt_recept_detail set fn_paid_amt=24600 where idx_dno=1000688;

select * from fnt_recept_detail_ipd where pb_cmp_cd='1' and fn_doc_type='002' and fn_doc_no='2008000265' and fn_cd='110502'

update fnt_recept_detail_ipd set fn_pay=0 where idx_no=363242;

select * from fnt_recept_detail_ipd where pb_cmp_cd='1' and ip_an='2007007362' and fn_cd=''
------ end

-- นอก
select * from fnt_recept_head where pb_cmp_cd='1' and op_hn='2002024913' and op_vt_date='2007-07-22' and op_vt_no=357 and op_asgn_no=373

select * from fnt_recept_detail where pb_cmp_cd='1' and fn_doc_type='003' and fn_doc_no='2007105041'

update fnt_recept_detail set fn_paid_amt=20100 where idx_dno=574818;

select * from fnt_recept_detail_opd where pb_cmp_cd='1' and fn_doc_type='003' and fn_doc_no='2007105041' and fn_cd='110502'

update fnt_recept_detail_opd set fn_pay=20100 where idx_no=731743;

select * from fnt_op_keep where pb_cmp_cd='1' and op_hn='2002024913' and op_vt_date='2007-07-22' and op_vt_no=357 and op_asgn_no=373 and recno=841437

update fnt_op_keep set fn_amt=20100 where recno=841437


-- นอก
select * from fnt_recept_head where pb_cmp_cd='1' and op_hn='2007007487' and op_vt_date='2007-05-14' and op_vt_no=234 and op_asgn_no=236

select * from fnt_recept_detail where pb_cmp_cd='1' and fn_doc_type='003' and fn_doc_no='2007067837'

update fnt_recept_detail set fn_paid_amt=12600 where idx_dno=397605;

select * from fnt_recept_detail_opd where pb_cmp_cd='1' and fn_doc_type='003' and fn_doc_no='2007067837' and fn_cd='110501'

update fnt_recept_detail_opd set fn_pay=12600 where idx_no=528060;

select * from fnt_op_keep where pb_cmp_cd='1' and op_hn='2007007487' and op_vt_date='2007-05-14' and op_vt_no=234 and op_asgn_no=236
and recno=613341

update fnt_op_keep set fn_amt=12600 where recno=613341


-- นอก
select * from fnt_recept_head where pb_cmp_cd='1' and op_hn='2003026319' and op_vt_date='2007-05-10' and op_vt_no=174 and op_asgn_no=179

select * from fnt_recept_detail where pb_cmp_cd='1' and fn_doc_type='003' and fn_doc_no='2007066048' and fn_cd='110501'

update fnt_recept_detail set fn_paid_amt=11100 where idx_dno=388722;

select * from fnt_recept_detail_opd where pb_cmp_cd='1' and fn_doc_type='003' and fn_doc_no='2007066048' and fn_cd='110501'

update fnt_recept_detail_opd set fn_pay=11100 where idx_no=517416;

select * from fnt_op_keep where pb_cmp_cd='1' and op_hn='2003026319' and op_vt_date='2007-05-10' and op_vt_no=174 and op_asgn_no=179
and recno=602277

update fnt_op_keep set fn_amt=11100 where recno=602277


-- นอก
select * from fnt_recept_head where pb_cmp_cd='1' and op_hn='2009033905' and op_vt_date='2009-08-30' and op_vt_no=291 and op_asgn_no=313

select * from fnt_recept_detail where pb_cmp_cd='1' and fn_doc_type='003' and fn_doc_no='2009114435' and fn_cd='110501'

update fnt_recept_detail set fn_paid_amt=12000 where idx_dno=2957251;

select * from fnt_recept_detail_opd where pb_cmp_cd='1' and fn_doc_type='003' and fn_doc_no='2009114435' and fn_cd='110501'

update fnt_recept_detail_opd set fn_pay=12000 where idx_no=5100448;

select * from fnt_op_keep where pb_cmp_cd='1' and op_hn='2009033905' and op_vt_date='2009-08-30' and op_vt_no=291 and op_asgn_no=313
and recno=5100448

update fnt_op_keep set fn_amt=12000 where recno=5100448


-- นอก  ยังไม่เสร็จ --------
select * from fnt_recept_head where pb_cmp_cd='1' and op_hn='2008164964' and op_vt_date='2009-01-08' and op_vt_no=398 and op_asgn_no=429

select * from fnt_recept_detail where pb_cmp_cd='1' and fn_doc_type='002' and fn_doc_no='2009000376' and fn_cd='110501'

update fnt_recept_detail set fn_paid_amt=12000 where idx_dno=2957251;

select * from fnt_recept_detail_opd where pb_cmp_cd='1' and fn_doc_type='003' and fn_doc_no='2009114435' and fn_cd='110501'

update fnt_recept_detail_opd set fn_pay=12000 where idx_no=5100448;

select * from fnt_op_keep where pb_cmp_cd='1' and op_hn='2009033905' and op_vt_date='2009-08-30' and op_vt_no=291 and op_asgn_no=313
and recno=5100448

update fnt_op_keep set fn_amt=12000 where recno=5100448

-- นอก
select * from fnt_recept_head where pb_cmp_cd='1' and op_hn='2008022583' and op_vt_date='2008-09-04' and op_vt_no=606 and op_asgn_no=666

select * from fnt_recept_detail where pb_cmp_cd='1' and fn_doc_type='003' and fn_doc_no='2008117261' and fn_cd='110501'

update fnt_recept_detail set fn_paid_amt=16500 where idx_dno=1567329;

select * from fnt_recept_detail_opd where pb_cmp_cd='1' and fn_doc_type='003' and fn_doc_no='2008117261' and fn_cd='110501'

update fnt_recept_detail_opd set fn_pay=16500 where idx_no=2166391;

select * from fnt_op_keep where pb_cmp_cd='1' and op_hn='2008022583' and op_vt_date='2008-09-04' and op_vt_no=606 and op_asgn_no=666
and recno=2456647

update fnt_op_keep set fn_amt=16500 where recno=2456647

-- นอก
select * from fnt_recept_head where pb_cmp_cd='1' and op_hn='2005035602' and op_vt_date='2008-08-19' and op_vt_no=170 and op_asgn_no=179

select * from fnt_recept_detail where pb_cmp_cd='1' and fn_doc_type='003' and fn_doc_no='2008108347' and fn_cd='110501'

update fnt_recept_detail set fn_paid_amt=12000 where idx_dno=1524464;

select * from fnt_recept_detail_opd where pb_cmp_cd='1' and fn_doc_type='003' and fn_doc_no='2008108347' and fn_cd='110501'

update fnt_recept_detail_opd set fn_pay=12000 where idx_no=2097823;

select * from fnt_op_keep where pb_cmp_cd='1' and op_hn='2005035602' and op_vt_date='2008-08-19' and op_vt_no=170 and op_asgn_no=179
and recno=2378582

update fnt_op_keep set fn_amt=12000 where recno=2378582


-- นอก
select * from fnt_recept_head where pb_cmp_cd='1' and op_hn='2008018921' and op_vt_date='2008-07-11' and op_vt_no=632 and op_asgn_no=683

select * from fnt_recept_detail where pb_cmp_cd='1' and fn_doc_type='003' and fn_doc_no='2008090339' and fn_cd='110502'

update fnt_recept_detail set fn_paid_amt=13500 where idx_dno=1437584;

select * from fnt_recept_detail_opd where pb_cmp_cd='1' and fn_doc_type='003' and fn_doc_no='2008090339' and fn_cd='110502'

update fnt_recept_detail_opd set fn_pay=9499 where idx_no=1952604;

select * from fnt_op_keep where pb_cmp_cd='1' and op_hn='2008018921' and op_vt_date='2008-07-11' and op_vt_no=632 and op_asgn_no=683
and recno=2205821

update fnt_op_keep set fn_amt=9500 where recno=2205821

-- นอก
select * from fnt_recept_head where pb_cmp_cd='1' and op_hn='2007020109' and op_vt_date='2007-10-17' and op_vt_no=494 and op_asgn_no=655

select * from fnt_recept_detail where pb_cmp_cd='1' and fn_doc_type='003' and fn_doc_no='2008040147' and fn_cd='110502'

update fnt_recept_detail set fn_paid_amt=20100 where idx_dno=1187564;

select * from fnt_recept_detail_opd where pb_cmp_cd='1' and fn_doc_type='003' and fn_doc_no='2008040147' and fn_cd='110502'

update fnt_recept_detail_opd set fn_pay=20100 where idx_no=1515136;

select * from fnt_op_keep where pb_cmp_cd='1' and op_hn='2007020109' and op_vt_date='2007-10-17' and op_vt_no=494 and op_asgn_no=655
and recno=1131020

update fnt_op_keep set fn_amt=20100 where recno=1131020


-- นอก
select * from opt_assign where pb_cmp_cd='1' and op_hn='2007017500' and op_vt_date='2007-08-07' and op_vt_no=109

select * from fnt_recept_head where pb_cmp_cd='1' and op_hn='2007017500' and op_vt_date='2007-08-07' and op_vt_no=109 and op_asgn_no=110

select * from fnt_recept_detail where pb_cmp_cd='1' and fn_doc_type='003' and fn_doc_no='2007114250' and fn_cd='110502'

update fnt_recept_detail set fn_paid_amt=16500 where idx_dno=617666;

select * from fnt_recept_detail_opd where pb_cmp_cd='1' and fn_doc_type='003' and fn_doc_no='2007114250' and fn_cd='110502'

update fnt_recept_detail_opd set fn_pay=16500 where idx_no=780881;

select * from fnt_op_keep where pb_cmp_cd='1' and op_hn='2007017500' and op_vt_date='2007-08-07' and op_vt_no=109 and op_asgn_no=110
and recno=1131020

update fnt_op_keep set fn_amt=20100 where recno=1131020


-- นอก
select * from fnt_recept_head where pb_cmp_cd='1' and op_hn='2007011410' and op_vt_date='2007-08-08' and op_vt_no=672 and op_asgn_no=701

select * from fnt_recept_detail where pb_cmp_cd='1' and fn_doc_type='003' and fn_doc_no='2007115462' and fn_cd='110502'

update fnt_recept_detail set fn_paid_amt=20100 where idx_dno=623438;

select * from fnt_recept_detail_opd where pb_cmp_cd='1' and fn_doc_type='003' and fn_doc_no='2007115462' and fn_cd='110502'

update fnt_recept_detail_opd set fn_pay=20100 where idx_no=787498;

select * from fnt_op_keep where pb_cmp_cd='1' and op_hn='2007011410' and op_vt_date='2007-08-08' and op_vt_no=672 and op_asgn_no=701
and recno=899789

update fnt_op_keep set fn_amt=20100 where recno=899789


-- นอก
select * from fnt_recept_head where pb_cmp_cd='1' and op_hn='2004033096' and op_vt_date='2007-11-07' and op_vt_no=350 and op_asgn_no=360

select * from fnt_recept_detail where pb_cmp_cd='1' and fn_doc_type='003' and fn_doc_no='2007164168' and fn_cd='110502'

update fnt_recept_detail set fn_paid_amt=11100 where idx_dno=859801;

select * from fnt_recept_detail_opd where pb_cmp_cd='1' and fn_doc_type='003' and fn_doc_no='2007164168' and fn_cd='110502'

update fnt_recept_detail_opd set fn_pay=7399 where idx_no=1056642;

select * from fnt_op_keep where pb_cmp_cd='1' and op_hn='2004033096' and op_vt_date='2007-11-07' and op_vt_no=350 and op_asgn_no=360
and recno=899789

update fnt_op_keep set fn_amt=7399 where recno=1199252

-- นอก
select * from fnt_recept_head where pb_cmp_cd='1' and op_hn='2007022819' and op_vt_date='2007-08-23' and op_vt_no=493 and op_asgn_no=535

select * from fnt_recept_detail where pb_cmp_cd='1' and fn_doc_type='003' and fn_doc_no='2007123888' and fn_cd='110502'

update fnt_recept_detail set fn_paid_amt=7800 where idx_dno=664095;

select * from fnt_recept_detail_opd where pb_cmp_cd='1' and fn_doc_type='003' and fn_doc_no='2007123888' and fn_cd='110502'

update fnt_recept_detail_opd set fn_pay=7800 where idx_no=833480;

select * from fnt_op_keep where pb_cmp_cd='1' and op_hn='2007022819' and op_vt_date='2007-08-23' and op_vt_no=493 and op_asgn_no=535
and recno=945906

update fnt_op_keep set fn_amt=7800 where recno=945906

-- นอก
select * from fnt_recept_head where pb_cmp_cd='1' and op_hn='1994040078' and op_vt_date='2007-08-24' and op_vt_no=105 and op_asgn_no=107

select * from fnt_recept_detail where pb_cmp_cd='1' and fn_doc_type='003' and fn_doc_no='2007123895' and fn_cd='110502'

update fnt_recept_detail set fn_paid_amt=12600 where idx_dno=664117;

select * from fnt_recept_detail_opd where pb_cmp_cd='1' and fn_doc_type='003' and fn_doc_no='2007123895' and fn_cd='110502'

update fnt_recept_detail_opd set fn_pay=12600 where idx_no=833509;

select * from fnt_op_keep where pb_cmp_cd='1' and op_hn='1994040078' and op_vt_date='2007-08-24' and op_vt_no=105 and op_asgn_no=107
and recno=945906

update fnt_op_keep set fn_amt=12600 where recno=949490

-- นอก
select * from fnt_recept_head where pb_cmp_cd='1' and op_hn='2006004076' and op_vt_date='2007-08-27' and op_vt_no=400 and op_asgn_no=579

select * from fnt_recept_detail where pb_cmp_cd='1' and fn_doc_type='003' and fn_doc_no='2008042879' and fn_cd='110503'

update fnt_recept_detail set fn_paid_amt=24000 where idx_dno=1200994;

select * from fnt_recept_detail_opd where pb_cmp_cd='1' and fn_doc_type='003' and fn_doc_no='2008042879' and fn_cd='110503'

update fnt_recept_detail_opd set fn_pay=12999 where idx_no=1538517;

select * from fnt_op_keep where pb_cmp_cd='1' and op_hn='2006004076' and op_vt_date='2007-08-27' and op_vt_no=400 and op_asgn_no=579
and recno=957820

update fnt_op_keep set fn_amt=12999 where recno=957820


-- นอก
select * from fnt_recept_head where pb_cmp_cd='1' and op_hn='2007020720' and op_vt_date='2007-08-28' and op_vt_no=340 and op_asgn_no=354

select * from fnt_recept_detail where pb_cmp_cd='1' and fn_doc_type='003' and fn_doc_no='2007125358' and fn_cd='110501'

update fnt_recept_detail set fn_paid_amt=fn_paid_amt-4500 where idx_dno=671329;

select * from fnt_recept_detail_opd where pb_cmp_cd='1' and fn_doc_type='003' and fn_doc_no='2007125358' and fn_cd='110501'

update fnt_recept_detail_opd set fn_pay=12999 where idx_no=1538517;

select * from fnt_op_keep where pb_cmp_cd='1' and op_hn='2006004076' and op_vt_date='2007-08-27' and op_vt_no=400 and op_asgn_no=579
and recno=957820

update fnt_op_keep set fn_amt=12999 where recno=957820

-- นอก
select * from fnt_recept_head where pb_cmp_cd='1' and op_hn='2005020119' and op_vt_date='2007-02-09' and op_vt_no=619 and op_asgn_no=638

select * from fnt_recept_detail where pb_cmp_cd='1' and fn_doc_type='003' and fn_doc_no='2007022717' and fn_cd='110502'

update fnt_recept_detail set fn_paid_amt=22500 where idx_dno=185691;

select * from fnt_recept_detail_opd where pb_cmp_cd='1' and fn_doc_type='003' and fn_doc_no='2007022717' and fn_cd='110502'

update fnt_recept_detail_opd set fn_pay=22500 where idx_no=280956;

select * from fnt_op_keep where pb_cmp_cd='1' and op_hn='2005020119' and op_vt_date='2007-02-09' and op_vt_no=619 and op_asgn_no=638
and recno=350594

update fnt_op_keep set fn_amt=22500 where recno=350594

-- นอก
select * from fnt_recept_head where pb_cmp_cd='1' and op_hn='2007031070' and op_vt_date='2010-09-24' and op_vt_no=36 and op_asgn_no=37

select * from fnt_recept_detail where pb_cmp_cd='1' and fn_doc_type='003' and fn_doc_no='2010129961' and fn_cd='110501'

update fnt_recept_detail set fn_paid_amt=fn_paid_amt+6000 where idx_dno=4674828;

select * from fnt_recept_detail_opd where pb_cmp_cd='1' and fn_doc_type='003' and fn_doc_no='2010129961' and fn_cd='110501'

update fnt_recept_detail_opd set fn_pay=fn_pay+6000 where idx_no=7318507;

select * from fnt_op_keep where pb_cmp_cd='1' and op_hn='2007031070' and op_vt_date='2010-09-24' and op_vt_no=36 and op_asgn_no=37
and recno=8459539

update fnt_op_keep set fn_amt=fn_amt+6000 where recno=8459539

-- นอก
select * from fnt_recept_head where pb_cmp_cd='1' and op_hn='2002027744' and op_vt_date='2007-11-15' and op_vt_no=310 and op_asgn_no=334

select * from fnt_recept_detail where pb_cmp_cd='1' and fn_doc_type='003' and fn_doc_no='2007169552' and fn_cd='110502'

update fnt_recept_detail set fn_paid_amt=12600 where idx_dno=887321;

select * from fnt_recept_detail_opd where pb_cmp_cd='1' and fn_doc_type='003' and fn_doc_no='2007169552' and fn_cd='110502'

update fnt_recept_detail_opd set fn_pay=12600 where idx_no=1087674;

select * from fnt_op_keep where pb_cmp_cd='1' and op_hn='2002027744' and op_vt_date='2007-11-15' and op_vt_no=310 and op_asgn_no=334
and recno=1238149

update fnt_op_keep set fn_amt=12600 where recno=1238149


-- นอก
select * from fnt_recept_head where pb_cmp_cd='1' and op_hn='1997011139' and op_vt_date='2007-07-25' and op_vt_no=789 and op_asgn_no=827

select * from fnt_recept_detail where pb_cmp_cd='1' and fn_doc_type='003' and fn_doc_no='2007108596' and fn_cd='110502'

update fnt_recept_detail set fn_paid_amt=20100 where idx_dno=591416;

select * from fnt_recept_detail_opd where pb_cmp_cd='1' and fn_doc_type='003' and fn_doc_no='2007108596' and fn_cd='110502'

update fnt_recept_detail_opd set fn_pay=20100 where idx_no=750500;

select * from fnt_op_keep where pb_cmp_cd='1' and op_hn='1997011139' and op_vt_date='2007-07-25' and op_vt_no=789 and op_asgn_no=827
and recno=853353

update fnt_op_keep set fn_amt=20100 where recno=853353


-- นอก
select * from fnt_recept_head where pb_cmp_cd='1' and op_hn='2003020083' and op_vt_date='2007-11-23' and op_vt_no=511 and op_asgn_no=557

select * from fnt_recept_detail where pb_cmp_cd='1' and fn_doc_type='003' and fn_doc_no='2007172349' and fn_cd='110502'

update fnt_recept_detail set fn_paid_amt=6000 where idx_dno=900423;

select * from fnt_recept_detail_opd where pb_cmp_cd='1' and fn_doc_type='003' and fn_doc_no='2007172349' and fn_cd='110502'

update fnt_recept_detail_opd set fn_pay=fn_pay+1000 where idx_no=1103067;

select * from fnt_op_keep where pb_cmp_cd='1' and op_hn='2003020083' and op_vt_date='2007-11-23' and op_vt_no=511 and op_asgn_no=557
and recno=1252595

update fnt_op_keep set fn_amt=fn_amt+1000 where recno=1252595


-- นอก
select * from fnt_recept_detail where pb_cmp_cd='1' and fn_doc_type='003'
and fn_doc_no=(select fn_doc_no from fnt_recept_head where pb_cmp_cd='1' and op_hn='2006022999' and op_vt_date='2007-09-12' and op_vt_no=337 and op_asgn_no=349)
and fn_cd='110502'

update fnt_recept_detail set fn_paid_amt=12600 where idx_dno=712667;

select * from fnt_recept_detail_opd where pb_cmp_cd='1' and fn_doc_type='003'
and fn_doc_no=(select fn_doc_no from fnt_recept_head where pb_cmp_cd='1' and op_hn='2006022999' and op_vt_date='2007-09-12' and op_vt_no=337 and op_asgn_no=349)
and fn_cd='110502'

update fnt_recept_detail_opd set fn_pay=fn_pay+2600 where idx_no=889535;

select * from fnt_op_keep where pb_cmp_cd='1' and op_hn='2006022999' and op_vt_date='2007-09-12' and op_vt_no=337 and op_asgn_no=349
and recno=1016809

update fnt_op_keep set fn_amt=fn_amt+2600 where recno=1016809


-- นอก
select * from fnt_recept_detail where pb_cmp_cd='1' and fn_doc_type='003'
and fn_doc_no=(select fn_doc_no from fnt_recept_head where pb_cmp_cd='1' and op_hn='2007016789' and op_vt_date='2007-09-23' and op_vt_no=432 and op_asgn_no=436)
and fn_cd='110502'

update fnt_recept_detail set fn_paid_amt=11100 where idx_dno=741271;

select * from fnt_recept_detail_opd where pb_cmp_cd='1' and fn_doc_type='003'
and fn_doc_no=(select fn_doc_no from fnt_recept_head where pb_cmp_cd='1' and op_hn='2007016789' and op_vt_date='2007-09-23' and op_vt_no=432 and op_asgn_no=436)
and fn_cd='110502'

update fnt_recept_detail_opd set fn_pay=11100 where idx_no=921764;

select * from fnt_op_keep where pb_cmp_cd='1' and op_hn='2007016789' and op_vt_date='2007-09-23' and op_vt_no=432 and op_asgn_no=436
and recno=1051926

update fnt_op_keep set fn_amt=11100 where recno=1051926

-- นอก
select * from fnt_recept_detail where pb_cmp_cd='1' and fn_doc_type='003'
and fn_doc_no=(select fn_doc_no from fnt_recept_head where pb_cmp_cd='1' and op_hn='2002029670' and op_vt_date='2007-09-28' and op_vt_no=535 and op_asgn_no=566)
and fn_cd='110502'

update fnt_recept_detail set fn_paid_amt=27600 where idx_dno=756076;

select * from fnt_recept_detail_opd where pb_cmp_cd='1' and fn_doc_type='003'
and fn_doc_no=(select fn_doc_no from fnt_recept_head where pb_cmp_cd='1' and op_hn='2002029670' and op_vt_date='2007-09-28' and op_vt_no=535 and op_asgn_no=566)
and fn_cd='110502'

update fnt_recept_detail_opd set fn_pay=fn_pay+600 where idx_no=938702;

select * from fnt_op_keep where pb_cmp_cd='1' and op_hn='2002029670' and op_vt_date='2007-09-28' and op_vt_no=535 and op_asgn_no=566
and recno=1070978

update fnt_op_keep set fn_amt=fn_amt+600 where recno=1070978

-- นอก
select * from fnt_recept_detail where pb_cmp_cd='1' and fn_doc_type='003'
and fn_doc_no=(select fn_doc_no from fnt_recept_head where pb_cmp_cd='1' and op_hn='2006029566' and op_vt_date='2007-05-15' and op_vt_no=161 and op_asgn_no=161)
and fn_cd='110502'

update fnt_recept_detail set fn_paid_amt=20100 where idx_dno=400636;

select * from fnt_recept_detail_opd where pb_cmp_cd='1' and fn_doc_type='003'
and fn_doc_no=(select fn_doc_no from fnt_recept_head where pb_cmp_cd='1' and op_hn='2006029566' and op_vt_date='2007-05-15' and op_vt_no=161 and op_asgn_no=161)
and fn_cd='110502'

update fnt_recept_detail_opd set fn_pay=20100 where idx_no=531489;

select * from fnt_op_keep where pb_cmp_cd='1' and op_hn='2002029670' and op_vt_date='2007-09-28' and op_vt_no=535 and op_asgn_no=566
and recno=616505

update fnt_op_keep set fn_amt=20100 where recno=616505

-- ใน
select * from fnt_recept_head where pb_cmp_cd='1' and ip_an='2007002074'

select * from fnt_recept_detail where pb_cmp_cd='1' and fn_doc_type='002' and fn_doc_no='2007009811' and fn_cd='110502'

update fnt_recept_detail set fn_paid_amt=7800 where idx_dno=506447;

select * from fnt_recept_detail_ipd where pb_cmp_cd='1' and fn_doc_type='002' and fn_doc_no='2007009811' and fn_cd='110502'

update fnt_recept_detail_ipd set fn_pay=0 where idx_no=181526;
update fnt_recept_detail_ipd set fn_pay=4000 where idx_no=181527;

select * from fnt_recept_detail_ipd where pb_cmp_cd='1' and ip_an='2007002074' and fn_cd=''
------ end

-- นอก
select * from fnt_recept_detail where pb_cmp_cd='1' and fn_doc_type='003'
and fn_doc_no=(select fn_doc_no from fnt_recept_head where pb_cmp_cd='1' and op_hn='2006038889' and op_vt_date='2007-06-20' and op_vt_no=642 and op_asgn_no=683)
and fn_cd='110502'

update fnt_recept_detail set fn_paid_amt=20100 where idx_dno=508636;

select * from fnt_recept_detail_opd where pb_cmp_cd='1' and fn_doc_type='003'
and fn_doc_no=(select fn_doc_no from fnt_recept_head where pb_cmp_cd='1' and op_hn='2006038889' and op_vt_date='2007-06-20' and op_vt_no=642 and op_asgn_no=683)
and fn_cd='110502'

update fnt_recept_detail_opd set fn_pay=20100 where idx_no=654976;

select * from fnt_op_keep where pb_cmp_cd='1' and op_hn='2006038889' and op_vt_date='2007-06-20' and op_vt_no=642 and op_asgn_no=683
and recno=736028

update fnt_op_keep set fn_amt=20100 where recno=736028


-- นอก
select * from fnt_recept_detail where pb_cmp_cd='1' and fn_doc_type='003'
and fn_doc_no=(select fn_doc_no from fnt_recept_head where pb_cmp_cd='1' and op_hn='2006007950' and op_vt_date='2010-12-28' and op_vt_no=472 and op_asgn_no=572 and fn_pay_sts='')
and fn_cd='110504'

update fnt_recept_detail set fn_paid_amt=22500 where idx_dno=5892960;

select * from fnt_recept_detail_opd where pb_cmp_cd='1' and fn_doc_type='003'
and fn_doc_no=(select fn_doc_no from fnt_recept_head where pb_cmp_cd='1' and op_hn='2006007950' and op_vt_date='2010-12-28' and op_vt_no=472 and op_asgn_no=572 and fn_pay_sts='')
and fn_cd='110504'

update fnt_recept_detail_opd set fn_pay=22500 where idx_no=9420342;

select * from fnt_op_keep where pb_cmp_cd='1' and op_hn='2006007950' and op_vt_date='2010-12-28' and op_vt_no=472 and op_asgn_no=572
and recno=11153147

update fnt_op_keep set fn_amt=22500 where recno=11153147


-- นอก
select * from fnt_recept_detail where pb_cmp_cd='1' and fn_doc_type='003'
and fn_doc_no=(select fn_doc_no from fnt_recept_head where pb_cmp_cd='1' and op_hn='2006013942' and op_vt_date='2010-10-19' and op_vt_no=195 and op_asgn_no=422 and fn_pay_sts='')
and fn_cd='110503'

update fnt_recept_detail set fn_paid_amt=12000 where idx_dno=4758188;

select * from fnt_recept_detail_opd where pb_cmp_cd='1' and fn_doc_type='003'
and fn_doc_no=(select fn_doc_no from fnt_recept_head where pb_cmp_cd='1' and op_hn='2006013942' and op_vt_date='2010-10-19' and op_vt_no=195 and op_asgn_no=422 and fn_pay_sts='')
and fn_cd='110503'

update fnt_recept_detail_opd set fn_pay=fn_pay+1000 where idx_no=7460692;

select * from fnt_op_keep where pb_cmp_cd='1' and op_hn='2006013942' and op_vt_date='2010-10-19' and op_vt_no=195 and op_asgn_no=422
and recno=8886315

update fnt_op_keep set fn_amt=fn_amt+1000
 where recno=8886315
 
 -- นอก
select * from fnt_recept_detail where pb_cmp_cd='1' and fn_doc_type='003'
and fn_doc_no=(select fn_doc_no from fnt_recept_head where pb_cmp_cd='1' and op_hn='2010054387' and op_vt_date='2010-10-07' and op_vt_no=368 and op_asgn_no=432 and fn_pay_sts='')
and fn_cd='110501'

update fnt_recept_detail set fn_paid_amt=12000 where idx_dno=4705133;

select * from fnt_recept_detail_opd where pb_cmp_cd='1' and fn_doc_type='003'
and fn_doc_no=(select fn_doc_no from fnt_recept_head where pb_cmp_cd='1' and op_hn='2010054387' and op_vt_date='2010-10-07' and op_vt_no=368 and op_asgn_no=432 and fn_pay_sts='')
and fn_cd='110501'

update fnt_recept_detail_opd set fn_pay=fn_pay+500 where idx_no=7370481;

select * from fnt_op_keep where pb_cmp_cd='1' and op_hn='2010054387' and op_vt_date='2010-10-07' and op_vt_no=368 and op_asgn_no=432
and recno=8655671

update fnt_op_keep set fn_amt=fn_amt+500
 where recno=8655671


-- นอก
select * from fnt_recept_detail where pb_cmp_cd='1' and fn_doc_type='003'
and fn_doc_no=(select fn_doc_no from fnt_recept_head where pb_cmp_cd='1' and op_hn='2007005410' and op_vt_date='2010-04-05' and op_vt_no=338 and op_asgn_no=389 and fn_pay_sts='')
and fn_cd='110503'

update fnt_recept_detail set fn_paid_amt=22500 where idx_dno=3898981;

select * from fnt_recept_detail_opd where pb_cmp_cd='1' and fn_doc_type='003'
and fn_doc_no=(select fn_doc_no from fnt_recept_head where pb_cmp_cd='1' and op_hn='2007005410' and op_vt_date='2010-04-05' and op_vt_no=338 and op_asgn_no=389 and fn_pay_sts='')
and fn_cd='110503'

update fnt_recept_detail_opd set fn_pay=fn_pay+11500 where idx_no=6022762;

select * from fnt_op_keep where pb_cmp_cd='1' and op_hn='2007005410' and op_vt_date='2010-04-05' and op_vt_no=338 and op_asgn_no=389
and recno=6973388

update fnt_op_keep set fn_amt=fn_amt+11500
 where recno=6973388


-- นอก
select * from fnt_recept_detail where pb_cmp_cd='1' and fn_doc_type='003'
and fn_doc_no=(select fn_doc_no from fnt_recept_head where pb_cmp_cd='1' and op_hn='2009053224' and op_vt_date='2010-01-11' and op_vt_no=239 and op_asgn_no=264 and fn_pay_sts='')
and fn_cd='110501'

update fnt_recept_detail set fn_paid_amt=16500 where idx_dno=3539412;

select * from fnt_recept_detail_opd where pb_cmp_cd='1' and fn_doc_type='003'
and fn_doc_no=(select fn_doc_no from fnt_recept_head where pb_cmp_cd='1' and op_hn='2009053224' and op_vt_date='2010-01-11' and op_vt_no=239 and op_asgn_no=264 and fn_pay_sts='')
and fn_cd='110501'

update fnt_recept_detail_opd set fn_pay=fn_pay+8500 where idx_no=5427912;

select * from fnt_op_keep where pb_cmp_cd='1' and op_hn='2009053224' and op_vt_date='2010-01-11' and op_vt_no=239 and op_asgn_no=264
and recno=6257202

update fnt_op_keep set fn_amt=fn_amt+8500
 where recno=6257202

 -- นอก
select * from fnt_recept_detail where pb_cmp_cd='1' and fn_doc_type='003'
and fn_doc_no=(select fn_doc_no from fnt_recept_head where pb_cmp_cd='1' and op_hn='2009052001' and op_vt_date='2010-11-12' and op_vt_no=387 and op_asgn_no=436 and fn_pay_sts='')
and fn_cd='110503'

update fnt_recept_detail set fn_paid_amt=12000 where idx_dno=4886893;

select * from fnt_recept_detail_opd where pb_cmp_cd='1' and fn_doc_type='003'
and fn_doc_no=(select fn_doc_no from fnt_recept_head where pb_cmp_cd='1' and op_hn='2009052001' and op_vt_date='2010-11-12' and op_vt_no=387 and op_asgn_no=436 and fn_pay_sts='')
and fn_cd='110503'

update fnt_recept_detail_opd set fn_pay=fn_pay+1000 where idx_no=7674554;

select * from fnt_op_keep where pb_cmp_cd='1' and op_hn='2009052001' and op_vt_date='2010-11-12' and op_vt_no=387 and op_asgn_no=437
and recno=9167133

update fnt_op_keep set fn_amt=fn_amt+1000
 where recno=9167133

  -- นอก
select * from fnt_recept_detail where pb_cmp_cd='1' and fn_doc_type='003'
and fn_doc_no=(select fn_doc_no from fnt_recept_head where pb_cmp_cd='1' and op_hn='2005031929' and op_vt_date='2010-01-05' and op_vt_no=329 and op_asgn_no=386 and fn_pay_sts='')
and fn_cd='110503'

update fnt_recept_detail set fn_paid_amt=12000 where idx_dno=3509965;

select * from fnt_recept_detail_opd where pb_cmp_cd='1' and fn_doc_type='003'
and fn_doc_no=(select fn_doc_no from fnt_recept_head where pb_cmp_cd='1' and op_hn='2005031929' and op_vt_date='2010-01-05' and op_vt_no=329 and op_asgn_no=386 and fn_pay_sts='')
and fn_cd='110503'

update fnt_recept_detail_opd set fn_pay=3500 where idx_no=5378275;

select * from fnt_op_keep where pb_cmp_cd='1' and op_hn='2005031929' and op_vt_date='2010-01-05' and op_vt_no=329 and op_asgn_no=386
and recno=6197305

update fnt_op_keep set fn_amt=fn_amt-4500
 where recno=6197305

-- นอก
select * from fnt_recept_detail where pb_cmp_cd='1' and fn_doc_type='003'
and fn_doc_no=(select fn_doc_no from fnt_recept_head where pb_cmp_cd='1' and op_hn='2009010127' and op_vt_date='2009-03-10' and op_vt_no=207 and op_asgn_no=233 and fn_pay_sts='')
and fn_cd='110503'

update fnt_recept_detail set fn_paid_amt=12000 where idx_dno=2193327;

select * from fnt_recept_detail_opd where pb_cmp_cd='1' and fn_doc_type='003'
and fn_doc_no=(select fn_doc_no from fnt_recept_head where pb_cmp_cd='1' and op_hn='2009010127' and op_vt_date='2009-03-10' and op_vt_no=207 and op_asgn_no=233 and fn_pay_sts='')
and fn_cd='110503'

update fnt_recept_detail_opd set fn_pay=3500 where idx_no=3198546;

select * from fnt_op_keep where pb_cmp_cd='1' and op_hn='2009010127' and op_vt_date='2009-03-10' and op_vt_no=207 and op_asgn_no=233
and recno=3631067

update fnt_op_keep set fn_amt=fn_amt-4500
 where recno=3631067

 -- นอก
select * from fnt_recept_detail where pb_cmp_cd='1' and fn_doc_type='002'
and fn_doc_no=(select fn_doc_no from fnt_recept_head where pb_cmp_cd='1' and op_hn='2008164964' and op_vt_date='2009-01-08' and op_vt_no=398 and op_asgn_no=429 and fn_pay_sts='')
and fn_cd='110501'

update fnt_recept_detail set fn_paid_amt=12000 where idx_dno=1916265;

select * from fnt_recept_detail_opd where pb_cmp_cd='1' and fn_doc_type='002'
and fn_doc_no=(select fn_doc_no from fnt_recept_head where pb_cmp_cd='1' and op_hn='2008164964' and op_vt_date='2009-01-08' and op_vt_no=398 and op_asgn_no=429 and fn_pay_sts='')
and fn_cd='110501'

update fnt_recept_detail_opd set fn_pay=fn_pay-4500 where idx_no=2739218;

select * from fnt_op_keep where pb_cmp_cd='1' and op_hn='2008164964' and op_vt_date='2009-01-08' and op_vt_no=398 and op_asgn_no=429
and recno=3106410

update fnt_op_keep set fn_amt=fn_amt-4500
 where recno=3106410

  -- นอก
select * from fnt_recept_detail where pb_cmp_cd='1' and fn_doc_type='002'
and fn_doc_no=(select fn_doc_no from fnt_recept_head where pb_cmp_cd='1' and op_hn='2008164964' and op_vt_date='2009-01-08' and op_vt_no=398 and op_asgn_no=429 and fn_pay_sts='')
and fn_cd='110501'

update fnt_recept_detail set fn_paid_amt=12000 where idx_dno=1916265;

select * from fnt_recept_detail_opd where pb_cmp_cd='1' and fn_doc_type='002'
and fn_doc_no=(select fn_doc_no from fnt_recept_head where pb_cmp_cd='1' and op_hn='2008164964' and op_vt_date='2009-01-08' and op_vt_no=398 and op_asgn_no=429 and fn_pay_sts='')
and fn_cd='110501'

update fnt_recept_detail_opd set fn_pay=fn_pay-4500 where idx_no=2739218;

select * from fnt_op_keep where pb_cmp_cd='1' and op_hn='2008164964' and op_vt_date='2009-01-08' and op_vt_no=398 and op_asgn_no=429
and recno=3106410

update fnt_op_keep set fn_amt=fn_amt-4500
 where recno=3106410


   -- นอก
select * from fnt_recept_detail where pb_cmp_cd='1' and fn_doc_type='003'
and fn_doc_no=(select fn_doc_no from fnt_recept_head where pb_cmp_cd='1' and op_hn='2006014260' and op_vt_date='2008-07-25' and op_vt_no=248 and op_asgn_no=262 and fn_pay_sts='')
and fn_cd='110502'

update fnt_recept_detail set fn_paid_amt=fn_paid_amt+5500 where idx_dno=1464636;

select * from fnt_recept_detail_opd where pb_cmp_cd='1' and fn_doc_type='003'
and fn_doc_no=(select fn_doc_no from fnt_recept_head where pb_cmp_cd='1' and op_hn='2006014260' and op_vt_date='2008-07-25' and op_vt_no=248 and op_asgn_no=262 and fn_pay_sts='')
and fn_cd='110502'

update fnt_recept_detail_opd set fn_pay=fn_pay-5500 where idx_no=1999187;

select * from fnt_op_keep where pb_cmp_cd='1' and op_hn='2006014260' and op_vt_date='2008-07-25' and op_vt_no=248 and op_asgn_no=262
and recno=2266829

update fnt_op_keep set fn_amt=fn_amt+5500
 where recno=2266829

 --ใน
select * from fnt_recept_head where pb_cmp_cd='1' and ip_an='2007003984'

select * from fnt_recept_detail where pb_cmp_cd='1' and fn_doc_type='003' and fn_doc_no='2007104374'

update fnt_recept_detail set fn_paid_amt=22500 where idx_dno=571572;

select * from fnt_recept_detail_ipd where pb_cmp_cd='1' and fn_doc_type='003' and fn_doc_no='2007104374' and fn_cd='110502'

update fnt_recept_detail_ipd set fn_pay=22500 where idx_no=203810;

select * from fnt_recept_detail_ipd where pb_cmp_cd='1' and ip_an='2007104374' and fn_cd=''

select * from fnt_ip_keep where pb_cmp_cd='1' and ip_an='2007003984'

update fnt_ip_keep set fn_amt=22500 where recno=239976
------ end

 --ใน
select * from fnt_recept_head where pb_cmp_cd='1' and ip_an='2008006263'

select * from fnt_recept_detail where pb_cmp_cd='1' and fn_doc_type='003' and fn_doc_no='2008134808'

update fnt_recept_detail set fn_paid_amt=22500 where idx_dno=1652438;

select * from fnt_recept_detail_ipd where pb_cmp_cd='1' and fn_doc_type='003' and fn_doc_no='2008134808' and fn_cd='110502'

update fnt_recept_detail_ipd set fn_pay=21830 where idx_no=715037;

select * from fnt_recept_detail_ipd where pb_cmp_cd='1' and ip_an='2008006263' and fn_cd=''

select * from fnt_ip_keep where pb_cmp_cd='1' and ip_an='2008006263'

update fnt_ip_keep set fn_amt=21830 where recno=751895
------ end


   -- นอก
select * from fnt_recept_detail where pb_cmp_cd='1' and fn_doc_type='003'
and fn_doc_no=(select fn_doc_no from fnt_recept_head where pb_cmp_cd='1' and op_hn='2007034885' and op_vt_date='2011-01-06' and op_vt_no=130 and op_asgn_no=147 and fn_pay_sts='')
and fn_cd='110502'

update fnt_recept_detail set fn_paid_amt=22500 where idx_dno=5145627;

select * from fnt_recept_detail_opd where pb_cmp_cd='1' and fn_doc_type='003'
and fn_doc_no=(select fn_doc_no from fnt_recept_head where pb_cmp_cd='1' and op_hn='2007034885' and op_vt_date='2011-01-06' and op_vt_no=130 and op_asgn_no=147 and fn_pay_sts='')
and fn_cd='110502'

update fnt_recept_detail_opd set fn_pay=21830 where idx_no=8165308;

select * from fnt_op_keep where pb_cmp_cd='1' and op_hn='2007034885' and op_vt_date='2011-01-06' and op_vt_no=130 and op_asgn_no=147
and recno=9643616

update fnt_op_keep set fn_amt=21830
 where recno=9643616


-- นอก
select * from fnt_recept_detail where pb_cmp_cd='1' and fn_doc_type='003'
and fn_doc_no=(select fn_doc_no from fnt_recept_head where pb_cmp_cd='1' and op_hn='2004019276' and op_vt_date='2008-08-22' and op_vt_no=123 and op_asgn_no=129 and fn_pay_sts='')
and fn_cd='110502'

update fnt_recept_detail set fn_paid_amt=12000 where idx_dno=1533642;

select * from fnt_recept_detail_opd where pb_cmp_cd='1' and fn_doc_type='003'
and fn_doc_no=(select fn_doc_no from fnt_recept_head where pb_cmp_cd='1' and op_hn='2004019276' and op_vt_date='2008-08-22' and op_vt_no=123 and op_asgn_no=129 and fn_pay_sts='')
and fn_cd='110502'

update fnt_recept_detail_opd set fn_pay=12000 where idx_no=2113277;

select * from fnt_op_keep where pb_cmp_cd='1' and op_hn='2004019276' and op_vt_date='2011-01-06' and op_vt_no=130 and op_asgn_no=147
and recno=2395219

update fnt_op_keep set fn_amt=12000
 where recno=2395219


-- นอก
select * from fnt_recept_detail where pb_cmp_cd='1' and fn_doc_type='003'
and fn_doc_no=(select fn_doc_no from fnt_recept_head where pb_cmp_cd='1' and op_hn='2003027300' and op_vt_date='2008-05-08' and op_vt_no=438 and op_asgn_no=472 and fn_pay_sts='')
and fn_cd='110503'

update fnt_recept_detail set fn_paid_amt=16500 where idx_dno=1287762;

select * from fnt_recept_detail_opd where pb_cmp_cd='1' and fn_doc_type='003'
and fn_doc_no=(select fn_doc_no from fnt_recept_head where pb_cmp_cd='1' and op_hn='2003027300' and op_vt_date='2008-05-08' and op_vt_no=438 and op_asgn_no=472 and fn_pay_sts='')
and fn_cd='110503'

update fnt_recept_detail_opd set fn_pay=6499 where idx_no=1690017;

select * from fnt_op_keep where pb_cmp_cd='1' and op_hn='2004019276' and op_vt_date='2011-01-06' and op_vt_no=130 and op_asgn_no=147
and recno=1919156

update fnt_op_keep set fn_amt=13501
 where recno=1919156

 -- นอก
select * from fnt_recept_detail where pb_cmp_cd='1' and fn_doc_type='003'
and fn_doc_no=(select fn_doc_no from fnt_recept_head where pb_cmp_cd='1' and op_hn='2006042797' and op_vt_date='2007-07-20' and op_vt_no=136 and op_asgn_no=137 and fn_pay_sts='')
and fn_cd='110503'

update fnt_recept_detail set fn_paid_amt=16500 where idx_dno=587451;

select * from fnt_recept_detail_opd where pb_cmp_cd='1' and fn_doc_type='003'
and fn_doc_no=(select fn_doc_no from fnt_recept_head where pb_cmp_cd='1' and op_hn='2006042797' and op_vt_date='2007-07-20' and op_vt_no=136 and op_asgn_no=137 and fn_pay_sts='')
and fn_cd='110503'

update fnt_recept_detail_opd set fn_pay=8501 where idx_no=746082;

select * from fnt_op_keep where pb_cmp_cd='1' and op_hn='2006042797' and op_vt_date='2007-07-20' and op_vt_no=136 and op_asgn_no=137
and recno=835398

update fnt_op_keep set fn_amt=8500
 where recno=835398

 -- นอก
select * from fnt_recept_detail where pb_cmp_cd='1' and fn_doc_type='003'
and fn_doc_no=(select fn_doc_no from fnt_recept_head where pb_cmp_cd='1' and op_hn='2002008130' and op_vt_date='2007-08-23' and op_vt_no=153 and op_asgn_no=159 and fn_pay_sts='')
and fn_cd='110503'

update fnt_recept_detail set fn_paid_amt=24000 where idx_dno=664064;

select * from fnt_recept_detail_opd where pb_cmp_cd='1' and fn_doc_type='003'
and fn_doc_no=(select fn_doc_no from fnt_recept_head where pb_cmp_cd='1' and op_hn='2002008130' and op_vt_date='2007-08-23' and op_vt_no=153 and op_asgn_no=159 and fn_pay_sts='')
and fn_cd='110503'

update fnt_recept_detail_opd set fn_pay=fn_pay+5000 where idx_no=833429;

select * from fnt_op_keep where pb_cmp_cd='1' and op_hn='2002008130' and op_vt_date='2007-08-23' and op_vt_no=153 and op_asgn_no=159
and recno=948188

update fnt_op_keep set fn_amt=fn_amt+5000
 where recno=948188

-- นอก
select * from fnt_recept_detail where pb_cmp_cd='1' and fn_doc_type='003'
and fn_doc_no=(select fn_doc_no from fnt_recept_head where pb_cmp_cd='1' and op_hn='2005024813' and op_vt_date='2008-02-07' and op_vt_no=234 and op_asgn_no=243 and fn_pay_sts='')
and fn_cd='110503'

update fnt_recept_detail set fn_paid_amt=22500 where idx_dno=1084708;

select * from fnt_recept_detail_opd where pb_cmp_cd='1' and fn_doc_type='003'
and fn_doc_no=(select fn_doc_no from fnt_recept_head where pb_cmp_cd='1' and op_hn='2005024813' and op_vt_date='2008-02-07' and op_vt_no=234 and op_asgn_no=243 and fn_pay_sts='')
and fn_cd='110503'

update fnt_recept_detail_opd set fn_pay=fn_pay+6000 where idx_no=1337231;

select * from fnt_op_keep where pb_cmp_cd='1' and op_hn='2005024813' and op_vt_date='2008-02-07' and op_vt_no=234 and op_asgn_no=243
and recno=1515717

update fnt_op_keep set fn_amt=fn_amt+6000
 where recno=1515717
 
-- นอก
select * from fnt_recept_detail where pb_cmp_cd='1' and fn_doc_type='003'
and fn_doc_no=(select fn_doc_no from fnt_recept_head where pb_cmp_cd='1' and op_hn='2005024813' and op_vt_date='2008-02-07' and op_vt_no=234 and op_asgn_no=243 and fn_pay_sts='')
and fn_cd='110503'

update fnt_recept_detail set fn_paid_amt=22500 where idx_dno=1084708;

select * from fnt_recept_detail_opd where pb_cmp_cd='1' and fn_doc_type='003'
and fn_doc_no=(select fn_doc_no from fnt_recept_head where pb_cmp_cd='1' and op_hn='2005024813' and op_vt_date='2008-02-07' and op_vt_no=234 and op_asgn_no=243 and fn_pay_sts='')
and fn_cd='110503'

update fnt_recept_detail_opd set fn_pay=fn_pay+6000 where idx_no=1337231;

select * from fnt_op_keep where pb_cmp_cd='1' and op_hn='2005024813' and op_vt_date='2008-02-07' and op_vt_no=234 and op_asgn_no=243
and recno=1515717

update fnt_op_keep set fn_amt=fn_amt+6000
 where recno=1515717
 
--ใน
select * from fnt_recept_head where pb_cmp_cd='1' and ip_an='2008000996'

select * from fnt_recept_detail where pb_cmp_cd='1' and fn_doc_type='001' and fn_doc_no='2008006233'

update fnt_recept_detail set fn_paid_amt=8572 where idx_dno=1135763;

select * from fnt_recept_detail_ipd where pb_cmp_cd='1' and fn_doc_type='001' and fn_doc_no='2008006233' and fn_cd='110502'

update fnt_recept_detail_ipd set fn_pay=5600 where idx_no=417863;

select * from fnt_recept_detail_ipd where pb_cmp_cd='1' and ip_an='2008000996' and fn_cd=''

select * from fnt_ip_keep where pb_cmp_cd='1' and ip_an='2008000996'  and fn_cd='110502'

update fnt_ip_keep set fn_amt=2400 where recno=454159
------ end

-- นอก
select * from fnt_recept_detail where pb_cmp_cd='1' and fn_doc_type='003'
and fn_doc_no=(select fn_doc_no from fnt_recept_head where pb_cmp_cd='1' and op_hn='1999026810' and op_vt_date='2007-08-06' and op_vt_no=650 and op_asgn_no=689 and fn_pay_sts='')
and fn_cd='110503'

update fnt_recept_detail set fn_paid_amt=12000 where idx_dno=617621;

select * from fnt_recept_detail_opd where pb_cmp_cd='1' and fn_doc_type='003'
and fn_doc_no=(select fn_doc_no from fnt_recept_head where pb_cmp_cd='1' and op_hn='1999026810' and op_vt_date='2007-08-06' and op_vt_no=650 and op_asgn_no=689 and fn_pay_sts='')
and fn_cd='110503'

update fnt_recept_detail_opd set fn_pay=fn_pay+1000 where idx_no=780835;

select * from fnt_op_keep where pb_cmp_cd='1' and op_hn='1999026810' and op_vt_date='2007-08-06' and op_vt_no=650 and op_asgn_no=689
and recno=892569

update fnt_op_keep set fn_amt=fn_amt+1000
 where recno=892569


-- นอก
select * from fnt_recept_detail where pb_cmp_cd='1' and fn_doc_type='003'
and fn_doc_no=(select fn_doc_no from fnt_recept_head where pb_cmp_cd='1' and op_hn='2001009525' and op_vt_date='2007-08-23' and op_vt_no=106 and op_asgn_no=109 and fn_pay_sts='')
and fn_cd='110501'

update fnt_recept_detail set fn_paid_amt=12000 where idx_dno=658222;

select * from fnt_recept_detail_opd where pb_cmp_cd='1' and fn_doc_type='003'
and fn_doc_no=(select fn_doc_no from fnt_recept_head where pb_cmp_cd='1' and op_hn='2001009525' and op_vt_date='2007-08-23' and op_vt_no=106 and op_asgn_no=109 and fn_pay_sts='')
and fn_cd='110501'

update fnt_recept_detail_opd set fn_pay=fn_pay+1000 where idx_no=826527;

select * from fnt_op_keep where pb_cmp_cd='1' and op_hn='1999026810' and op_vt_date='2007-08-06' and op_vt_no=650 and op_asgn_no=689
and recno=945308

update fnt_op_keep set fn_amt=fn_amt+1000
 where recno=945308

-- นอก
select * from fnt_recept_detail where pb_cmp_cd='1' and fn_doc_type='002'
and fn_doc_no=(select fn_doc_no from fnt_recept_head where pb_cmp_cd='1' and op_hn='2008164964' and op_vt_date='2009-01-08' and op_vt_no=398 and op_asgn_no=429 and fn_pay_sts='')
and fn_cd='110501'

update fnt_recept_detail set fn_paid_amt=12000, fn_disc_amt=0 where idx_dno=1916265;

select * from fnt_recept_detail_opd where pb_cmp_cd='1' and fn_doc_type='003'
and fn_doc_no=(select fn_doc_no from fnt_recept_head where pb_cmp_cd='1' and op_hn='2001009525' and op_vt_date='2007-08-23' and op_vt_no=106 and op_asgn_no=109 and fn_pay_sts='')
and fn_cd='110501'

update fnt_recept_detail_opd set fn_pay=fn_pay+1000 where idx_no=826527;

select * from fnt_op_keep where pb_cmp_cd='1' and op_hn='1999026810' and op_vt_date='2007-08-06' and op_vt_no=650 and op_asgn_no=689
and recno=945308

update fnt_op_keep set fn_amt=fn_amt+1000
 where recno=945308

-- นอก
select * from fnt_recept_detail where pb_cmp_cd='1' and fn_doc_type='003'
and fn_doc_no=(select fn_doc_no from fnt_recept_head where pb_cmp_cd='1' and op_hn='2007007968' and op_vt_date='2008-05-28' and op_vt_no=129 and op_asgn_no=132 and fn_pay_sts='')
and fn_cd='110503'

update fnt_recept_detail set fn_paid_amt=16500 where idx_dno=1359856;

select * from fnt_recept_detail_opd where pb_cmp_cd='1' and fn_doc_type='003'
and fn_doc_no=(select fn_doc_no from fnt_recept_head where pb_cmp_cd='1' and op_hn='2007007968' and op_vt_date='2008-05-28' and op_vt_no=129 and op_asgn_no=132 and fn_pay_sts='')
and fn_cd='110503'

update fnt_recept_detail_opd set fn_pay=fn_pay+5500 where idx_no=1815780;

select * from fnt_op_keep where pb_cmp_cd='1' and op_hn='2007007968' and op_vt_date='2008-05-28' and op_vt_no=129 and op_asgn_no=132
and recno=2001289

update fnt_op_keep set fn_amt=fn_amt+5500
 where recno=2001289


-- นอก
select * from fnt_recept_detail where pb_cmp_cd='1' and fn_doc_type='003'
and fn_doc_no=(select fn_doc_no from fnt_recept_head where pb_cmp_cd='1' and op_hn='2006033896' and op_vt_date='2008-08-28' and op_vt_no=412 and op_asgn_no=449 and fn_pay_sts='')
and fn_cd='110503'

update fnt_recept_detail set fn_paid_amt=22500 where idx_dno=1549101;

select * from fnt_recept_detail_opd where pb_cmp_cd='1' and fn_doc_type='003'
and fn_doc_no=(select fn_doc_no from fnt_recept_head where pb_cmp_cd='1' and op_hn='2006033896' and op_vt_date='2008-08-28' and op_vt_no=412 and op_asgn_no=449 and fn_pay_sts='')
and fn_cd='110503'

update fnt_recept_detail_opd set fn_pay=10000 where idx_no=2137834;

select * from fnt_op_keep where pb_cmp_cd='1' and op_hn='2006033896' and op_vt_date='2008-08-28' and op_vt_no=412 and op_asgn_no=449
and recno=2423953

update fnt_op_keep set fn_amt=fn_amt+2000
 where recno=2423953


 update fnt_recept_detail_opd set fn_pay=fn_pay+7500 where idx_no=2423953;
 
select * from fnt_recept_detail_opd where idx_no=2423953
 
select * from amt_head

select a.op_hn, a.AM_REQ_NO, a.AM_XMESSAGE,
(b.pb_pfx_des||' '||b.em_name||' '||b.em_sname) as doc_name,
a.am_xstart
from amt_head a
left join emm_employee b on(b.em_cd=a.AM_TO_DR_CD and b.em_cmp_cd=a.AM_TO_DEP_CMP_CD)
where a.op_hn='2006000019' and date(a.am_xstart) = '2006-10-31 00:00:00' and a.PB_CMP_CD='1'
--where a.op_hn='2004028635' and a.am_xstart between '2011-08-01 00:00:00' and '2011-08-01 00:00:00' and a.PB_CMP_CD='1'


amt_head

select * from fnt_recept_detail

create index amt_head_pk1 on amt_head(PB_CMP_CD, op_hn, am_xstart)

OPD_BANLANCEZING2

drop function fn_PAID;

create function fn_PAID(in_pb_cmp_cd varchar(20), in_op_hn varchar(20),
in_op_vt_no int, in_op_vt_date date, in_op_asgn_no int, in_op_asgn_date date)
returns float
begin atomic
      declare x float;
      set x =(select sum(f.fn_paid_amt+f.fn_disc_amt)
      from fnt_recept_head b left join
      fnt_recept_detail f on(f.pb_cmp_cd=b.pb_cmp_cd and f.fn_doc_no=b.fn_doc_no and f.fn_doc_type=b.fn_doc_type)
      where b.pb_cmp_cd=in_pb_cmp_cd and b.op_hn=in_op_hn and b.OP_VT_NO=in_op_vt_no and b.OP_VT_DATE=in_op_vt_date
      and b.OP_ASGN_NO=in_op_asgn_no and b.OP_ASGN_DATE=in_op_asgn_date and b.FN_PAY_STS='');
      return x;
end

drop function fn_pay;

create function fn_pay(in_pb_cmp_cd varchar(20), in_op_hn varchar(20),
in_op_vt_no int, in_op_vt_date date, in_op_asgn_no int, in_op_asgn_date date)
returns float
begin atomic
      declare x float;
      set x = (select sum(fn_amt)
          from fnt_op_keep
          where pb_cmp_cd=in_pb_cmp_cd and op_hn=in_op_hn
          and OP_VT_NO=in_op_vt_no and OP_VT_DATE=in_op_vt_date
          and OP_ASGN_NO=in_op_asgn_no and OP_ASGN_DATE=in_op_asgn_date);
      return x;
end

select * from fnt_op_keep

drop view opd_banlancezing2

CREATE view opd_banlancezing2
    (
        pb_cmp_cd,
        op_vt_date,
        op_vt_no,
        op_asgn_date,
        op_asgn_no,
        op_hn,
        op_hn_local,
        ptname,
        ArrPay,
        fn_pay_cd
    ) AS
SELECT
    a.pb_cmp_cd,
    a.op_vt_date,
    a.op_vt_no,
    a.OP_ASGN_DATE,
    a.OP_ASGN_NO,
    a.op_hn,
    c.op_hn_local,
    (b.pb_pfx_des||b.op_name||' '||b.op_sname) AS ptname,
    (coalesce(fn_pay(a.pb_cmp_cd, a.op_hn, a.op_vt_no, a.op_vt_date, a.OP_ASGN_NO, a.OP_ASGN_DATE), 0)-
    coalesce(fn_PAID(a.pb_cmp_cd, a.op_hn, a.op_vt_no, a.op_vt_date, a.OP_ASGN_NO, a.OP_ASGN_DATE), 0)) as ArrPay,
    a.fn_pay_cd
FROM opt_assign a
LEFT JOIN
    opm_pt b ON(b.op_hn=a.op_hn)
LEFT JOIN
    opm_pt_local c ON(c.op_hn=a.op_hn
    AND c.pb_cmp_cd=a.pb_cmp_cd)
WHERE a.OP_ASGN_FN_STS=''
    and a.AD_STS<>'ADMIT'
    and a.op_asgn_sts<>'CANCEL'
    
select * from fnt_recept_head

values DB2ADMIN.fn_pay('1', '2006012221', 2, date('2006-11-30'), 2, date('2006-11-30'))

select * from opt_assign where fn_pay_cd=

select * from v_extraacc_head where pb_cmp_cd='1' and (pb_now between '2011-08-04 00:00:00.000000' and '2011-08-04 23:59:59.999999') and fn_doc_type='009' order by fn_doc_date desc

select * from fnm_extraacc

pb_now between '2011-08-04 00:00:00.000000' and '2011-08-04 23:59:59.999999')

select * from fnm_document_type

CREATE view v_extraacc_head
    (
        pb_cmp_cd,
        op_hn,
        op_hn_local,
        op_name,
        PB_INOUT,
        fn_doc_type,
        fn_doc_no,
        fn_doc_date,
        pb_rec_des,
        fn_doc_des,
        ar_name,
        pb_user_now,
        op_vt_no,
        op_vt_date,
        pb_user_last,
        fn_pay_sts,
        op_asgn_no,
        op_asgn_date,
        pb_now
    ) AS
    
    
SELECT DISTINCT
    rh.pb_cmp_cd,
    rh.op_hn,
    --rh.op_hn_local,
    --a.op_name,
    rh.PB_INOUT,
    rh.fn_doc_type,
    rh.fn_doc_no,
    rh.fn_doc_date,
    rs.pb_rec_des,
    dt.fn_doc_des,
    rtrim(ltrim(ar.firstname ||' '|| ar.name1)) AS ar_name,
    rh.pb_user_now,
    rh.op_vt_no,
    rh.op_vt_date,
    rh.pb_user_last,
    rh.fn_pay_sts,
    rh.op_asgn_no,
    rh.op_asgn_date,
    rh.pb_now
FROM fnt_recept_head rh
LEFT JOIN
    fnm_extraacc a ON(a.op_hn=rh.op_hn
    AND a.pb_cmp_cd=rh.pb_cmp_cd
    and a.PB_INOUT=rh.PB_INOUT)
--LEFT JOIN
--    opt_assign ass ON(ass.op_hn=rh.op_hn
--    AND ass.op_vt_date=rh.op_vt_date
--    AND ass.op_vt_no=rh.op_vt_no
--    AND ass.pb_cmp_cd=rh.pb_cmp_cd)
LEFT JOIN
    pbm_record_status rs ON(rs.pb_rec_cd=rh.fn_pay_sts)
LEFT JOIN
    fnm_document_type dt ON(dt.fn_doc_type=rh.fn_doc_type)
LEFT JOIN
    BCAR ar ON (ar.code=rh.ar_cd)
where rh.pb_cmp_cd='1' and (rh.pb_now between '2011-08-04 00:00:00.000000' and '2011-08-04 23:59:59.999999') and rh.fn_doc_type='009' order by rh.fn_doc_date desc

select * from pht_ohreq

select * from pht_ihreq


select
    a.IP_AN,
    a.OP_HN,
    d.pb_pfx_des||' '||d.op_name||' '||d.op_sname as PTfullname,
    a.FN_PAY_CD,
    e.FN_PAY_DES,
    e.fn_pay_cd2 ,
    case
        when a.PH_DOC_TYPE='PAYIPD'
        then '????'
        when a.PH_DOC_TYPE='RETIPD'
        then '???'
    end as DES,
    a.PH_DOC_TYPE,
    b.fn_cd,
    c.fn_desthi,
    sum(
    case
        when a.PH_DOC_TYPE='PAYIPD'
        then (b.ph_pay_qnty*b.ph_pri)
        else 0
    end
    )-sum(
    case
        when a.PH_DOC_TYPE='RETIPD'
        then (b.ph_RET_qnty*b.ph_pri)
        else 0
    end
    ) sumpri ,
    sum(
    case
        when a.PH_DOC_TYPE='PAYIPD'
        then (b.ph_pay_qnty)
        else 0
    end
    )-sum(
    case
        when a.PH_DOC_TYPE='RETIPD'
        then (b.ph_RET_qnty)
        else 0
    end
    ) qnty ,
    b.ph_pri,
    b.ph_drug_cd,
    f.ph_tradname,
    a.ph_doc_date,
    a.ph_doc_time
from (pht_ihreq a
left join
    opm_pt d on a.OP_HN=d.OP_HN)
left join
    fnm_pay e on a.FN_PAY_CD=e.FN_PAY_CD ,
    (pht_idreq b
left join
    fnm_code c on b.fn_cd=c.fn_cd)
left join
    phm_drug f on b.ph_drug_cd =f.ph_drug_cd
where a.PB_CMP_CD=b.PB_CMP_CD
    and a.PB_DEP_CD=b.PB_DEP_CD
    and a.PH_DOC_TYPE=b.PH_DOC_TYPE
    and a.PH_DOC_NO=b.PH_DOC_NO
    and a.req_CMP_CD='2'
    and
    (
        (
            a.PH_DOC_TYPE='PAYIPD'
        )
        or
        (
            a.PH_DOC_TYPE='RETIPD'
        )
    )
    and a.Ip_AN='2010000001'
    and
    (
        a.ph_doc_date between '2010-03-01 00:00:00' and '2010-08-01 00:00:00'
    )
GROUP BY a.IP_AN,
    a.OP_HN,
    d.pb_pfx_des,
    d.op_name,
    d.op_sname,
    a.FN_PAY_CD,
    e.FN_PAY_DES,
    e.fn_pay_cd2,
    a.PH_DOC_TYPE,
    b.fn_cd,
    c.fn_desthi,
    b.ph_pri ,
    b.ph_drug_cd,
    f.ph_tradname,
    a.ph_doc_date,
    a.ph_doc_time
order by b.fn_cd,
    a.IP_AN,
    a.OP_HN,
    a.PH_DOC_TYPE,
    b.ph_drug_cd
    
    
select pb_icd10_cd, pb_icd10_des from pbm_icd10

select pb_icd9_cd, pb_icd9_des from pbm_icd9


select * from pbm_icd9

select * from pbm_ctrl_detail where pb_cmp_cd='50'

select * from scm_user where pb_cmp_cd='1'

select * from scm_user_detail where pb_cmp_cd='1'