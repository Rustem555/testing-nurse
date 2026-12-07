-- Fresh isolated demo database only. Never apply to production.
create table public.users (
 id uuid primary key references auth.users(id) on delete cascade,
 created_at timestamptz not null default now(), email text not null,
 display_name text not null, status integer default 1, paid integer default 0,
 "terminationOfAccess" timestamptz, "numberOfQuestions" integer
);
create table public.global (
 id uuid primary key default gen_random_uuid(), condition boolean not null default false, "orderNumber" integer not null default 0, price double precision not null default 0, promokod text, "countPromo" integer, "numberOfFreeTests" integer, "durationOfAccess" integer,
 "adminEmail" text
);
create table public.subject (
 id uuid primary key default gen_random_uuid(), "nameSubject" text,
 "numberOfQuestions" integer, "numberOfQuestions2" integer, demo integer
);
create table public.questionnaire (
 uuid uuid primary key default gen_random_uuid(), subject uuid references public.subject(id),
 number integer not null, question text not null, aa text, bb text, cc text, dd text,
 answer integer not null check(answer between 1 and 4)
);
create table public.questionnaire2 (like public.questionnaire including all);
create table public."questionnaireDemo" (like public.questionnaire including all);
alter table public.users enable row level security;
create policy own_read on public.users for select to authenticated using (id = auth.uid());
create policy own_insert on public.users for insert to authenticated with check (id = auth.uid() and email = auth.jwt()->>'email');
create policy own_update on public.users for update to authenticated using (id = auth.uid()) with check (id = auth.uid() and email = auth.jwt()->>'email');
revoke all on public.users from anon, authenticated;
grant select, insert on public.users to authenticated;
grant update(display_name, "numberOfQuestions") on public.users to authenticated;
do $$ declare t text; begin
 foreach t in array array['global','subject','questionnaire','questionnaire2','questionnaireDemo'] loop
 execute format('alter table public.%I enable row level security',t);
 execute format('revoke all on public.%I from anon, authenticated',t);
 execute format('grant select on public.%I to authenticated',t);
 execute format('create policy read_authenticated on public.%I for select to authenticated using (true)',t);
 end loop;
end $$;
grant select on public.global, public.subject, public."questionnaireDemo" to anon;
create policy demo_global on public.global for select to anon using (true);
create policy demo_subject on public.subject for select to anon using (true);
create policy demo_questions on public."questionnaireDemo" for select to anon using (true);
insert into public.global(condition) values(false);
insert into public.subject(id,"nameSubject","numberOfQuestions","numberOfQuestions2",demo)
values ('11111111-1111-4111-8111-111111111111','Synthetic arithmetic practice',4,4,1);
insert into public.questionnaire(subject,number,question,aa,bb,cc,dd,answer)
select '11111111-1111-4111-8111-111111111111', n, format('What is %s + 1?',n), (n+1)::text,n::text,(n+2)::text,(n+3)::text,1 from generate_series(1,4) n;
insert into public.questionnaire2 select * from public.questionnaire;
insert into public."questionnaireDemo" select * from public.questionnaire;
