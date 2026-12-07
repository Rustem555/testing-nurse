begin;
insert into auth.users values ('aaaaaaaa-aaaa-4aaa-8aaa-aaaaaaaaaaaa'), ('bbbbbbbb-bbbb-4bbb-8bbb-bbbbbbbbbbbb');
insert into public.users(id,email,display_name) values
 ('aaaaaaaa-aaaa-4aaa-8aaa-aaaaaaaaaaaa','a@example.invalid','Synthetic A'),
 ('bbbbbbbb-bbbb-4bbb-8bbb-bbbbbbbbbbbb','b@example.invalid','Synthetic B');
set local role anon;
do $$ begin
 if (select count(*) from public."questionnaireDemo") <> 4 then raise exception 'Demo inaccessible'; end if;
 begin
  perform * from public.users;
  raise exception 'Anonymous profile access unexpectedly allowed';
 exception when insufficient_privilege then null; end;
 begin
  perform * from public.questionnaire;
  raise exception 'Anonymous full quiz access unexpectedly allowed';
 exception when insufficient_privilege then null; end;
end $$;
reset role;
set local role authenticated;
select set_config('request.jwt.claim.sub','aaaaaaaa-aaaa-4aaa-8aaa-aaaaaaaaaaaa',true);
select set_config('request.jwt.claims','{"email":"a@example.invalid"}',true);
do $$ declare changed int; begin
 if (select count(*) from public.users) <> 1 then raise exception 'Profile isolation failed'; end if;
 if (select count(*) from public.questionnaire) <> 4 then raise exception 'Full course inaccessible'; end if;
 if (select count(*) from public.questionnaire2) <> 4 then raise exception 'Second course inaccessible'; end if;
 update public.users set display_name='Synthetic updated' where id='bbbbbbbb-bbbb-4bbb-8bbb-bbbbbbbbbbbb';
 get diagnostics changed = row_count;
 if changed <> 0 then raise exception 'Cross-user write allowed'; end if;
 update public.users set display_name='Synthetic updated' where id='aaaaaaaa-aaaa-4aaa-8aaa-aaaaaaaaaaaa';
 get diagnostics changed = row_count;
 if changed <> 1 then raise exception 'Own profile write failed'; end if;
 begin
  update public.questionnaire set answer=2;
  raise exception 'Question-bank write allowed';
 exception when insufficient_privilege then null; end;
end $$;
reset role;
rollback;
