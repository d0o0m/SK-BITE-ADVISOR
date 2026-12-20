-- Security tests for schema.sql, run against a LOCAL PostgreSQL test database only.
-- See supabase/SETUP.md ("Re-running the security tests"). Never run this in Supabase:
-- it creates fake users and test catches.
\set QUIET on
\pset footer off
-- helpers (created as postgres, security invoker)
create or replace function public.t_err(q text) returns text language plpgsql as $$
begin execute q; return 'NO ERROR'; exception when others then return 'ERROR: '||sqlerrm; end $$;
create or replace function public.t_rows(q text) returns text language plpgsql as $$
declare n int; begin execute q; get diagnostics n = row_count; return n||' rows'; exception when others then return 'ERROR: '||sqlerrm; end $$;
grant execute on function public.t_err(text), public.t_rows(text) to anon, authenticated;
insert into auth.users values ('00000000-0000-0000-0000-00000000000a'),('00000000-0000-0000-0000-00000000000b'),
 ('00000000-0000-0000-0000-00000000000c'),('00000000-0000-0000-0000-00000000000d'),('00000000-0000-0000-0000-00000000000e');
-- a=Kirk phone, b=Dave phone, c=stranger, d=Mom phone, e=Kirk 2nd phone
select id as kirk from members where display_name='Kirk' \gset
select id as grp0 from groups \gset
\echo '=== 1. Signed-out visitor (anon) ==='
set role anon;
select 'list_anglers' t, count(*) from list_anglers();
select 'read catches' t, t_err('select * from catches') r;
select 'read members' t, t_err('select * from members') r;
select 'call sign_in' t, t_err($$select angler_sign_in('00000000-0000-0000-0000-000000000000','1234')$$) r;
reset role;
\echo '=== 2. Stranger with an anonymous session, not linked to an angler ==='
set role authenticated; select set_config('request.jwt.claim.sub','00000000-0000-0000-0000-00000000000c',false) \gset
select 'see members' t, count(*) from members;
select 'my_angler' t, my_angler();
select 'add angler' t, admin_add_angler('Hacker');
select 'insert catch as Kirk' t, t_err(format($$insert into catches(member_id,group_id,client_id,species,length_in,caught_at) values (%L,%L,'x','Walleye',20,now())$$, :'kirk', :'grp0')) r;
select 'upload photo' t, t_err(format($$insert into storage.objects(bucket_id,name) values ('catch-photos', %L)$$, :'grp0'||'/'||:'kirk'||'/s.jpg')) r;
select 'create contest' t, t_err(format($$insert into contests(group_id,name,starts_on,ends_on,species) values (%L,'x','2027-01-01','2027-02-01','{Walleye}')$$, :'grp0')) r;
select 'groups visible' t, count(*) from groups;
select 'Kirk first-time pin by stranger? (risk accepted: claim race)' t;
reset role;
\echo '=== 3. Kirk claims his name and sets up ==='
set role authenticated; select set_config('request.jwt.claim.sub','00000000-0000-0000-0000-00000000000a',false) \gset
select 'set pin' t, angler_set_pin(:'kirk','1234');
select 'set pin again' t, angler_set_pin(:'kirk','9999');
select 'my_angler' t, my_angler()->>'display_name' n, my_angler()->>'is_organizer' org;
select 'add Dave' t, admin_add_angler('Dave');
select 'add " dave " dup' t, admin_add_angler(' dave ');
select 'add Mom' t, admin_add_angler('Mom');
select 'add 31-char name' t, admin_add_angler(repeat('x',31));
reset role;
select id as dave from members where display_name='Dave' \gset
select id as mom from members where display_name='Mom' \gset
select id as grp from groups \gset
set role authenticated; select set_config('request.jwt.claim.sub','00000000-0000-0000-0000-00000000000a',false) \gset
select 'Kirk own catch' t, t_rows(format($$insert into catches(member_id,group_id,client_id,species,length_in,weight_lb,lat,lon,conditions,caught_at) values (%L,%L,'k1','Walleye',24,4,52.1,-106.6,'Pressure 1015',  '2027-01-10 10:00-06')$$, :'kirk', :'grp')) r;
select 'Kirk catch as Dave' t, t_err(format($$insert into catches(member_id,group_id,client_id,species,length_in,caught_at) values (%L,%L,'k2','Walleye',99,now())$$, :'dave', :'grp')) r;
select 'Kirk same client_id twice' t, t_err(format($$insert into catches(member_id,group_id,client_id,species,length_in,caught_at) values (%L,%L,'k1','Walleye',24,now())$$, :'kirk', :'grp')) r;
select 'bad species' t, t_err(format($$insert into catches(member_id,group_id,client_id,species,length_in,caught_at) values (%L,%L,'k3','Goldeye',10,now())$$, :'kirk', :'grp')) r;
select 'insert with hidden col' t, t_err(format($$insert into catches(member_id,group_id,client_id,species,length_in,caught_at,hidden) values (%L,%L,'k4','Walleye',10,now(),true)$$, :'kirk', :'grp')) r;
reset role;
\echo '=== 4. Dave ==='
set role authenticated; select set_config('request.jwt.claim.sub','00000000-0000-0000-0000-00000000000b',false) \gset
select 'sign in before pin' t, angler_sign_in(:'dave','1111');
select 'pin "12"' t, angler_set_pin(:'dave','12');
select 'pin "abcd"' t, angler_set_pin(:'dave','abcd');
select 'set pin 5678' t, angler_set_pin(:'dave','5678')->>'ok' ok;
select 'sees Kirk catch w/ GPS+conditions' t, species, length_in, lat, lon, conditions from catches where member_id=:'kirk';
select 'update Kirk catch' t, t_rows(format($$update catches set length_in=99 where member_id=%L$$, :'kirk')) r;
select 'delete Kirk catch' t, t_rows(format($$delete from catches where member_id=%L$$, :'kirk')) r;
select 'own catch' t, t_rows(format($$insert into catches(member_id,group_id,client_id,species,length_in,caught_at,photo_path) values (%L,%L,'d1','Walleye',24,'2027-01-09 10:00-06', %L)$$, :'dave', :'grp', :'grp'||'/'||:'dave'||'/d1.jpg')) r;
select 'unhide own (hidden col)' t, t_err($$update catches set hidden=false where client_id='d1'$$) r;
select 'move own catch to Kirk' t, t_err(format($$update catches set member_id=%L where client_id='d1'$$, :'kirk')) r;
select 'edit own length' t, t_rows($$update catches set length_in=25 where client_id='d1'$$) r;
select 'insert member' t, t_err(format($$insert into members(group_id,display_name) values (%L,'Fake')$$, :'grp')) r;
select 'make self organizer' t, t_err($$update members set is_organizer=true$$) r;
select 'read pin hashes?' t, t_err('select pin_hash from members') r;
select 'read lockouts?' t, t_err('select failed_attempts from members') r;
select 'read names' t, string_agg(display_name, ', ') from (select display_name from members order by 1) x;
select 'add angler' t, admin_add_angler('X');
select 'reset Kirk pin' t, admin_reset_pin(:'kirk');
select 'hide Kirk catch' t, admin_set_catch_hidden((select id from catches where client_id='k1'), true);
select 'create contest' t, t_err(format($$insert into contests(group_id,name,starts_on,ends_on,species) values (%L,'x','2027-01-01','2027-02-01','{Walleye}')$$, :'grp')) r;
select 'direct link device to Kirk' t, t_err(format($$insert into member_devices values (auth.uid(), %L)$$, :'kirk')) r;
\echo '--- storage'
select 'upload own photo' t, t_rows(format($$insert into storage.objects(bucket_id,name) values ('catch-photos', %L)$$, :'grp'||'/'||:'dave'||'/d1.jpg')) r;
select 'upload into Kirk folder' t, t_err(format($$insert into storage.objects(bucket_id,name) values ('catch-photos', %L)$$, :'grp'||'/'||:'kirk'||'/evil.jpg')) r;
reset role;
insert into storage.objects(bucket_id,name) values ('catch-photos', :'grp'||'/'||:'kirk'||'/k1.jpg');
set role authenticated; select set_config('request.jwt.claim.sub','00000000-0000-0000-0000-00000000000b',false) \gset
select 'see Kirk photo' t, count(*) from storage.objects where name like '%k1.jpg';
select 'delete Kirk photo' t, t_rows($$delete from storage.objects where name like '%k1.jpg'$$) r;
reset role;
\echo '=== 5. Stranger guesses Daves PIN ==='
set role authenticated; select set_config('request.jwt.claim.sub','00000000-0000-0000-0000-00000000000c',false) \gset
select 'try '||n t, angler_sign_in(:'dave', lpad(n::text,4,'0')) from generate_series(1,6) n;
select 'correct pin while locked' t, angler_sign_in(:'dave','5678')->>'error' e;
select 'stranger sees photos' t, count(*) from storage.objects;
select 'stranger sees catches' t, count(*) from catches;
reset role;
update members set locked_until=null where id=:'dave';
\echo '=== 6. Mom, contest, hide ==='
set role authenticated; select set_config('request.jwt.claim.sub','00000000-0000-0000-0000-00000000000d',false) \gset
select 'Mom pin' t, angler_set_pin(:'mom','2468')->>'ok';
select t_rows(format($$insert into catches(member_id,group_id,client_id,species,length_in,caught_at) values (%L,%L,'m1','Walleye',25,'2027-01-12 10:00-06'),(%L,%L,'m2','Walleye',30,'2026-12-01 10:00-06'),(%L,%L,'m3','Walleye',20,'2027-01-31 23:30-06')$$, :'mom',:'grp',:'mom',:'grp',:'mom',:'grp')) r;
reset role;
set role authenticated; select set_config('request.jwt.claim.sub','00000000-0000-0000-0000-00000000000a',false) \gset
select 'create contest' t, t_rows(format($$insert into contests(group_id,name,starts_on,ends_on,species) values (%L,'Jan Walleye','2027-01-01','2027-01-31','{Walleye,Burbot}')$$, :'grp')) r;
select id as con from contests \gset
\echo '--- leaderboard (Dave 25 on Jan 9, Mom 25 on Jan 12 -> Dave wins tie; Mom 30 on Dec 1 outside dates; Kirk 24)'
select rank, display_name, length_in, caught_at from contest_leaderboard(:'con','Walleye');
select 'species not in contest' t, count(*) from contest_leaderboard(:'con','Sauger');
select 'hide Dave catch' t, admin_set_catch_hidden((select id from catches where client_id='d1'), true);
select 'organizer still sees hidden' t, count(*) from catches where hidden;
select rank, display_name, length_in from contest_leaderboard(:'con','Walleye');
reset role;
set role authenticated; select set_config('request.jwt.claim.sub','00000000-0000-0000-0000-00000000000d',false) \gset
select 'Mom sees Dave hidden catch' t, count(*) from catches where client_id='d1';
reset role;
set role authenticated; select set_config('request.jwt.claim.sub','00000000-0000-0000-0000-00000000000b',false) \gset
select 'Dave sees own hidden' t, count(*) from catches where client_id='d1';
select 'Dave deletes own hidden' t, 'skipped';
reset role;
\echo '=== 7. Reset PIN, 2nd phone, remove ==='
set role authenticated; select set_config('request.jwt.claim.sub','00000000-0000-0000-0000-00000000000a',false) \gset
select 'unhide' t, admin_set_catch_hidden((select id from catches where client_id='d1'), false);
select 'reset Dave' t, admin_reset_pin(:'dave');
select 'remove self' t, admin_remove_angler(:'kirk');
select 'remove Mom' t, admin_remove_angler(:'mom');
select 'list' t, string_agg(display_name||':'||has_pin, ', ') from list_anglers();
reset role;
set role authenticated; select set_config('request.jwt.claim.sub','00000000-0000-0000-0000-00000000000b',false) \gset
select 'Dave phone after reset' t, my_angler();
select 'Dave sees catches' t, count(*) from catches;
select 'Dave new pin' t, angler_set_pin(:'dave','1357')->>'ok';
select 'Dave catches kept' t, count(*) from catches where member_id=:'dave';
reset role;
set role authenticated; select set_config('request.jwt.claim.sub','00000000-0000-0000-0000-00000000000d',false) \gset
select 'Mom after removal' t, my_angler(), (select count(*) from catches) c;
select 'Mom sign in again' t, angler_sign_in(:'mom','2468');
reset role;
set role authenticated; select set_config('request.jwt.claim.sub','00000000-0000-0000-0000-00000000000e',false) \gset
select 'Kirk 2nd phone' t, angler_sign_in(:'kirk','1234')->>'ok';
select 'leaderboard (Mom removed)' t, string_agg(display_name||' '||length_in, ', ') from contest_leaderboard(:'con','Walleye');
select 'sign out' t, angler_sign_out(); select 'after sign out' t, my_angler();
reset role;
select 'pin stored hashed' t, left(pin_hash,4), length(pin_hash) from members where id=:'kirk';
\echo '=== 8. Tallies (Log a Tally) ==='
set role authenticated; select set_config('request.jwt.claim.sub','00000000-0000-0000-0000-00000000000c',false) \gset
select 'stranger reads tallies' t, count(*) from tallies;
select 'stranger skunk as Kirk' t, t_err(format($$insert into tallies(member_id,group_id,client_id,fished_on,counts) values (%L,%L,'xs','2027-01-10','{}')$$, :'kirk', :'grp')) r;
select 'stranger inserts as Kirk' t, t_err(format($$insert into tallies(member_id,group_id,client_id,fished_on,counts) values (%L,%L,'x','2027-01-10','{"Walleye":1}')$$, :'kirk', :'grp')) r;
reset role;
set role authenticated; select set_config('request.jwt.claim.sub','00000000-0000-0000-0000-00000000000a',false) \gset
select 'Kirk own tally' t, t_rows(format($$insert into tallies(member_id,group_id,client_id,fished_on,lake,depth,counts) values (%L,%L,'t1','2027-01-10','Blackstrap','18 ft','{"Northern Pike":1,"Yellow Perch":8}')$$, :'kirk', :'grp')) r;
select 'same client_id twice' t, t_err(format($$insert into tallies(member_id,group_id,client_id,fished_on,counts) values (%L,%L,'t1','2027-01-11','{"Walleye":1}')$$, :'kirk', :'grp')) r;
select 'upsert same client_id' t, t_rows(format($$insert into tallies(member_id,group_id,client_id,fished_on,lake,counts) values (%L,%L,'t1','2027-01-10','Blackstrap','{"Northern Pike":1,"Yellow Perch":9}') on conflict (member_id,client_id) do update set counts=excluded.counts$$, :'kirk', :'grp')) r;
select 'bad: unknown species' t, t_err(format($$insert into tallies(member_id,group_id,client_id,fished_on,counts) values (%L,%L,'b1','2027-01-10','{"Goldeye":3}')$$, :'kirk', :'grp')) r;
select 'bad: zero' t, t_err(format($$insert into tallies(member_id,group_id,client_id,fished_on,counts) values (%L,%L,'b2','2027-01-10','{"Walleye":0}')$$, :'kirk', :'grp')) r;
select 'bad: 1000' t, t_err(format($$insert into tallies(member_id,group_id,client_id,fished_on,counts) values (%L,%L,'b3','2027-01-10','{"Walleye":1000}')$$, :'kirk', :'grp')) r;
select 'bad: 2.5' t, t_err(format($$insert into tallies(member_id,group_id,client_id,fished_on,counts) values (%L,%L,'b4','2027-01-10','{"Walleye":2.5}')$$, :'kirk', :'grp')) r;
select 'bad: text value' t, t_err(format($$insert into tallies(member_id,group_id,client_id,fished_on,counts) values (%L,%L,'b5','2027-01-10','{"Walleye":"8"}')$$, :'kirk', :'grp')) r;
select 'skunked: empty {} ok' t, t_rows(format($$insert into tallies(member_id,group_id,client_id,fished_on,lake,counts) values (%L,%L,'s1','2027-01-12','Pike Lake','{}')$$, :'kirk', :'grp')) r;
select 'skunked: delete own' t, t_rows($$delete from tallies where client_id='s1' and member_id=my_member_id()$$) r;
select 'bad: null counts' t, t_err(format($$insert into tallies(member_id,group_id,client_id,fished_on,counts) values (%L,%L,'b6','2027-01-10',null)$$, :'kirk', :'grp')) r;
select 'bad: array' t, t_err(format($$insert into tallies(member_id,group_id,client_id,fished_on,counts) values (%L,%L,'b7','2027-01-10','[1,2]')$$, :'kirk', :'grp')) r;
select 'bad: lake 101 chars' t, t_err(format($$insert into tallies(member_id,group_id,client_id,fished_on,lake,counts) values (%L,%L,'b8','2027-01-10',repeat('x',101),'{"Walleye":1}')$$, :'kirk', :'grp')) r;
select 'insert with id col' t, t_err(format($$insert into tallies(id,member_id,group_id,client_id,fished_on,counts) values (gen_random_uuid(),%L,%L,'b9','2027-01-10','{"Walleye":1}')$$, :'kirk', :'grp')) r;
select 'Kirk edits own' t, t_rows($$update tallies set lake='Blackstrap Lake' where client_id='t1'$$) r;
reset role;
set role authenticated; select set_config('request.jwt.claim.sub','00000000-0000-0000-0000-00000000000b',false) \gset
select 'Dave sees Kirk tally' t, lake, counts from tallies where member_id=:'kirk';
select 'Dave updates Kirk tally' t, t_rows(format($$update tallies set counts='{"Walleye":99}' where member_id=%L$$, :'kirk')) r;
select 'Dave deletes Kirk tally' t, t_rows(format($$delete from tallies where member_id=%L$$, :'kirk')) r;
select 'Dave inserts as Kirk' t, t_err(format($$insert into tallies(member_id,group_id,client_id,fished_on,counts) values (%L,%L,'dx','2027-01-10','{"Walleye":1}')$$, :'kirk', :'grp')) r;
select 'Dave own tally' t, t_rows(format($$insert into tallies(member_id,group_id,client_id,fished_on,counts) values (%L,%L,'d1','2027-01-11','{"Walleye":3}')$$, :'dave', :'grp')) r;
select 'Dave moves own to Kirk' t, t_err(format($$update tallies set member_id=%L where client_id='d1'$$, :'kirk')) r;
select 'Dave deletes own' t, t_rows($$delete from tallies where client_id='d1' and member_id=my_member_id()$$) r;
reset role;
set role authenticated; select set_config('request.jwt.claim.sub','00000000-0000-0000-0000-00000000000d',false) \gset
select 'removed Mom reads tallies' t, count(*) from tallies;
reset role;
set role anon;
select 'anon reads tallies' t, t_err('select * from tallies') r;
reset role;
select 'tallies left (Kirk t1 only)' t, string_agg(client_id||' '||counts::text, ', ') from tallies;
