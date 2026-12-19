-- FIED PRO SENEGAL — socle sécurisé de la plateforme
-- Exécuter dans Supabase SQL Editor avant seed.sql.
create extension if not exists pgcrypto;

create table if not exists public.fied_profiles (
  user_id uuid primary key references auth.users(id) on delete cascade,
  full_name text not null default '',
  email text,
  phone text,
  role text not null default 'candidate' check (role in ('candidate','admin')),
  created_at timestamptz not null default now()
);

create table if not exists public.fied_candidate_applications (
  id uuid primary key default gen_random_uuid(),
  user_id uuid not null unique references public.fied_profiles(user_id) on delete cascade,
  full_name text not null,
  email text,
  phone text not null,
  region text not null,
  experience text,
  status text not null default 'submitted' check (status in ('submitted','payment_review','approved','rejected')),
  payment_reference text,
  payment_verified boolean not null default false,
  payment_verified_at timestamptz,
  admin_note text,
  reviewed_by uuid references public.fied_profiles(user_id),
  reviewed_at timestamptz,
  created_at timestamptz not null default now(),
  updated_at timestamptz not null default now()
);

create table if not exists public.fied_courses (
  id uuid primary key default gen_random_uuid(),
  slug text not null unique,
  title text not null,
  summary text not null,
  duration_minutes integer not null default 120 check (duration_minutes > 0),
  level text not null default 'Fondamental',
  objectives jsonb not null default '[]'::jsonb,
  lessons jsonb not null default '[]'::jsonb,
  position integer not null default 0,
  is_published boolean not null default true,
  created_by uuid references public.fied_profiles(user_id),
  created_at timestamptz not null default now(),
  updated_at timestamptz not null default now()
);

create table if not exists public.fied_course_enrollments (
  id uuid primary key default gen_random_uuid(),
  course_id uuid not null references public.fied_courses(id) on delete cascade,
  user_id uuid not null references public.fied_profiles(user_id) on delete cascade,
  enrolled_at timestamptz not null default now(),
  unique(course_id,user_id)
);

create table if not exists public.fied_course_materials (
  id uuid primary key default gen_random_uuid(),
  course_id uuid not null references public.fied_courses(id) on delete cascade,
  title text not null,
  description text,
  storage_path text,
  external_url text,
  file_name text,
  mime_type text,
  uploaded_by uuid references public.fied_profiles(user_id),
  created_at timestamptz not null default now(),
  constraint fied_material_source_check check (
    (storage_path is not null and external_url is null) or
    (storage_path is null and external_url is not null)
  )
);

create table if not exists public.fied_tests (
  id uuid primary key default gen_random_uuid(),
  course_id uuid not null unique references public.fied_courses(id) on delete cascade,
  slug text not null unique,
  title text not null,
  instructions text not null default 'Choisissez une réponse par question. Le résultat est calculé automatiquement.',
  pass_mark integer not null default 70 check (pass_mark between 1 and 100),
  is_published boolean not null default true,
  created_at timestamptz not null default now()
);

create table if not exists public.fied_test_questions (
  id uuid primary key default gen_random_uuid(),
  test_id uuid not null references public.fied_tests(id) on delete cascade,
  question_key text not null unique,
  prompt text not null,
  choices jsonb not null,
  position integer not null default 0
);

-- La clé de correction est séparée des questions : elle n'est jamais exposée aux candidats.
create table if not exists public.fied_test_answer_keys (
  question_id uuid primary key references public.fied_test_questions(id) on delete cascade,
  correct_option smallint not null check (correct_option between 0 and 5),
  rationale text
);

create table if not exists public.fied_test_attempts (
  id uuid primary key default gen_random_uuid(),
  test_id uuid not null references public.fied_tests(id) on delete cascade,
  user_id uuid not null references public.fied_profiles(user_id) on delete cascade,
  score numeric(5,2) not null,
  correct_count integer not null,
  total_questions integer not null,
  passed boolean not null,
  submitted_at timestamptz not null default now()
);

create table if not exists public.fied_certifications (
  id uuid primary key default gen_random_uuid(),
  user_id uuid not null unique references public.fied_profiles(user_id) on delete cascade,
  certificate_number text not null unique,
  full_name_snapshot text not null,
  score_average numeric(5,2) not null,
  issued_at timestamptz not null default now(),
  issued_by uuid references public.fied_profiles(user_id),
  signature_label text not null default 'FIED PRO SENEGAL — Service de la certification',
  revoked_at timestamptz
);

create or replace function public.fied_is_admin()
returns boolean language sql stable security definer set search_path=public
as $$ select exists (select 1 from public.fied_profiles p where p.user_id=auth.uid() and p.role='admin'); $$;

create or replace function public.fied_candidate_is_approved()
returns boolean language sql stable security definer set search_path=public
as $$ select exists (
  select 1 from public.fied_candidate_applications a
  where a.user_id=auth.uid() and a.status='approved' and a.payment_verified=true
); $$;

create or replace function public.fied_handle_new_user()
returns trigger language plpgsql security definer set search_path=public
as $$
declare
  v_name text;
  v_phone text;
  v_region text;
  v_experience text;
begin
  v_name := coalesce(new.raw_user_meta_data->>'full_name','');
  v_phone := coalesce(new.raw_user_meta_data->>'phone','');
  v_region := coalesce(new.raw_user_meta_data->>'region','');
  v_experience := nullif(new.raw_user_meta_data->>'experience','');
  insert into public.fied_profiles(user_id,full_name,email,phone,role)
  values(new.id,v_name,new.email,v_phone,'candidate')
  on conflict(user_id) do update set full_name=excluded.full_name,email=excluded.email,phone=excluded.phone;
  if v_name<>'' and v_phone<>'' and v_region<>'' then
    insert into public.fied_candidate_applications(user_id,full_name,email,phone,region,experience)
    values(new.id,v_name,new.email,v_phone,v_region,v_experience)
    on conflict(user_id) do nothing;
  end if;
  return new;
end;
$$;

drop trigger if exists fied_auth_user_created on auth.users;
create trigger fied_auth_user_created after insert on auth.users
for each row execute procedure public.fied_handle_new_user();

create or replace function public.fied_can_read_material(p_object_name text)
returns boolean language sql stable security definer set search_path=public
as $$
  select public.fied_is_admin() or exists (
    select 1
    from public.fied_course_materials m
    join public.fied_course_enrollments e on e.course_id=m.course_id
    where m.storage_path=p_object_name and e.user_id=auth.uid()
  );
$$;

-- Tout nouveau cours publié est automatiquement accessible aux candidats déjà validés.
create or replace function public.fied_enroll_approved_candidates_on_new_course()
returns trigger language plpgsql security definer set search_path=public
as $
begin
  if new.is_published then
    insert into public.fied_course_enrollments(course_id,user_id)
    select new.id,a.user_id
    from public.fied_candidate_applications a
    where a.status='approved' and a.payment_verified=true
    on conflict(course_id,user_id) do nothing;
  end if;
  return new;
end;
$;

drop trigger if exists fied_auto_enroll_approved_candidates on public.fied_courses;
create trigger fied_auto_enroll_approved_candidates
after insert or update of is_published on public.fied_courses
for each row execute procedure public.fied_enroll_approved_candidates_on_new_course();

create or replace function public.fied_submit_payment_reference(p_reference text)
returns jsonb language plpgsql security definer set search_path=public
as $$
declare v_id uuid;
begin
  if auth.uid() is null then raise exception 'Connexion requise.'; end if;
  if length(trim(coalesce(p_reference,''))) < 4 then raise exception 'La référence de transaction est trop courte.'; end if;
  update public.fied_candidate_applications
  set payment_reference=trim(p_reference),status='payment_review',updated_at=now()
  where user_id=auth.uid() and status<>'approved'
  returning id into v_id;
  if v_id is null then raise exception 'Candidature introuvable ou déjà approuvée.'; end if;
  return jsonb_build_object('success',true,'message','Référence transmise à l’administration.');
end;
$$;

create or replace function public.fied_admin_confirm_payment(p_application_id uuid)
returns jsonb language plpgsql security definer set search_path=public
as $$
begin
  if not public.fied_is_admin() then raise exception 'Accès administrateur requis.'; end if;
  update public.fied_candidate_applications
  set payment_verified=true,payment_verified_at=now(),updated_at=now()
  where id=p_application_id and payment_reference is not null;
  if not found then raise exception 'Candidature introuvable ou référence de paiement absente.'; end if;
  return jsonb_build_object('success',true);
end;
$$;

create or replace function public.fied_admin_review_application(p_application_id uuid,p_decision text,p_note text default null)
returns jsonb language plpgsql security definer set search_path=public
as $$
declare v_user uuid;
begin
  if not public.fied_is_admin() then raise exception 'Accès administrateur requis.'; end if;
  if p_decision not in ('approved','rejected') then raise exception 'Décision invalide.'; end if;
  select user_id into v_user from public.fied_candidate_applications where id=p_application_id;
  if v_user is null then raise exception 'Candidature introuvable.'; end if;
  if p_decision='approved' and not exists (
    select 1 from public.fied_candidate_applications where id=p_application_id and payment_verified=true
  ) then raise exception 'Le paiement doit être vérifié avant la validation.'; end if;
  update public.fied_candidate_applications
  set status=p_decision,admin_note=p_note,reviewed_by=auth.uid(),reviewed_at=now(),updated_at=now()
  where id=p_application_id;
  if p_decision='approved' then
    insert into public.fied_course_enrollments(course_id,user_id)
    select id,v_user from public.fied_courses where is_published=true
    on conflict(course_id,user_id) do nothing;
  end if;
  return jsonb_build_object('success',true,'status',p_decision);
end;
$$;

create or replace function public.fied_submit_test(p_test_id uuid,p_answers jsonb)
returns jsonb language plpgsql security definer set search_path=public
as $
declare
  v_total integer;
  v_answer_count integer;
  v_unique_count integer;
  v_correct integer;
  v_score numeric(5,2);
  v_pass boolean;
  v_mark integer;
  v_attempt uuid;
begin
  if auth.uid() is null or not public.fied_candidate_is_approved() then raise exception 'Votre candidature doit être validée pour accéder aux évaluations.'; end if;
  if not exists (
    select 1 from public.fied_tests t
    join public.fied_course_enrollments e on e.course_id=t.course_id and e.user_id=auth.uid()
    where t.id=p_test_id and t.is_published=true
  ) then raise exception 'Évaluation indisponible.'; end if;
  select count(*),max(t.pass_mark) into v_total,v_mark from public.fied_test_questions q
  join public.fied_tests t on t.id=q.test_id where q.test_id=p_test_id;
  if v_total=0 then raise exception 'Cette évaluation ne contient pas encore de questions.'; end if;
  if jsonb_typeof(p_answers)<>'array' or jsonb_array_length(p_answers)<>v_total then
    raise exception 'Veuillez répondre à toutes les questions.';
  end if;
  select count(*),count(distinct a.question_id)
    into v_answer_count,v_unique_count
  from jsonb_to_recordset(p_answers) as a(question_id uuid,selected_option smallint);
  if v_answer_count<>v_total or v_unique_count<>v_total then
    raise exception 'Chaque question doit recevoir une réponse unique.';
  end if;
  if exists (
    select 1 from jsonb_to_recordset(p_answers) as a(question_id uuid,selected_option smallint)
    left join public.fied_test_questions q on q.id=a.question_id and q.test_id=p_test_id
    where q.id is null
  ) then raise exception 'Une réponse ne correspond pas à cette évaluation.'; end if;
  select count(*) into v_correct
  from jsonb_to_recordset(p_answers) as a(question_id uuid,selected_option smallint)
  join public.fied_test_questions q on q.id=a.question_id and q.test_id=p_test_id
  join public.fied_test_answer_keys k on k.question_id=q.id and k.correct_option=a.selected_option;
  v_score := round((v_correct::numeric/v_total::numeric)*100,2);
  v_pass := v_score>=coalesce(v_mark,70);
  insert into public.fied_test_attempts(test_id,user_id,score,correct_count,total_questions,passed)
  values(p_test_id,auth.uid(),v_score,v_correct,v_total,v_pass) returning id into v_attempt;
  return jsonb_build_object('attempt_id',v_attempt,'score',v_score,'correct',v_correct,'total',v_total,'passed',v_pass,'pass_mark',v_mark);
end;
$;

create or replace function public.fied_admin_issue_certificate(p_user_id uuid)
returns jsonb language plpgsql security definer set search_path=public
as $$
declare v_name text; v_tests integer; v_passed integer; v_average numeric(5,2); v_number text; v_cert public.fied_certifications;
begin
  if not public.fied_is_admin() then raise exception 'Accès administrateur requis.'; end if;
  if not exists (select 1 from public.fied_candidate_applications where user_id=p_user_id and status='approved' and payment_verified=true) then
    raise exception 'La candidature ou le paiement n’est pas validé.';
  end if;
  select count(*) into v_tests from public.fied_tests where is_published=true;
  if v_tests=0 then raise exception 'Aucune évaluation publiée.'; end if;
  select count(*) into v_passed from (
    select t.id
    from public.fied_tests t
    join lateral (
      select a.passed from public.fied_test_attempts a
      where a.test_id=t.id and a.user_id=p_user_id
      order by a.submitted_at desc limit 1
    ) last_attempt on true
    where t.is_published=true and last_attempt.passed=true
  ) passed_tests;
  if v_passed<v_tests then raise exception 'Le candidat doit réussir les % évaluations publiées (%/%).',v_tests,v_passed,v_tests; end if;
  select full_name into v_name from public.fied_profiles where user_id=p_user_id;
  select round(avg(best_score),2) into v_average from (
    select max(score) as best_score from public.fied_test_attempts a
    join public.fied_tests t on t.id=a.test_id
    where a.user_id=p_user_id and t.is_published=true group by t.id
  ) scores;
  v_number := 'FIED-'||to_char(now(),'YYYY')||'-'||upper(substr( replace(gen_random_uuid()::text,'-',''),1,8));
  insert into public.fied_certifications(user_id,certificate_number,full_name_snapshot,score_average,issued_by)
  values(p_user_id,v_number,coalesce(v_name,'Candidat FIED PRO'),coalesce(v_average,0),auth.uid())
  on conflict(user_id) do update set certificate_number=excluded.certificate_number,
    full_name_snapshot=excluded.full_name_snapshot,score_average=excluded.score_average,
    issued_at=now(),issued_by=auth.uid(),revoked_at=null
  returning * into v_cert;
  return jsonb_build_object('certificate_number',v_cert.certificate_number,'full_name',v_cert.full_name_snapshot,'score',v_cert.score_average);
end;
$$;

create or replace function public.fied_verify_certificate(p_certificate_number text)
returns jsonb language plpgsql stable security definer set search_path=public
as $$
declare v_cert public.fied_certifications;
begin
  select * into v_cert from public.fied_certifications
  where certificate_number=upper(trim(p_certificate_number)) and revoked_at is null;
  if not found then return jsonb_build_object('valid',false); end if;
  return jsonb_build_object('valid',true,'certificate_number',v_cert.certificate_number,
    'full_name',v_cert.full_name_snapshot,'issued_at',v_cert.issued_at,
    'signature_label',v_cert.signature_label);
end;
$$;

alter table public.fied_profiles enable row level security;
alter table public.fied_candidate_applications enable row level security;
alter table public.fied_courses enable row level security;
alter table public.fied_course_enrollments enable row level security;
alter table public.fied_course_materials enable row level security;
alter table public.fied_tests enable row level security;
alter table public.fied_test_questions enable row level security;
alter table public.fied_test_answer_keys enable row level security;
alter table public.fied_test_attempts enable row level security;
alter table public.fied_certifications enable row level security;

drop policy if exists fied_profiles_read_self_or_admin on public.fied_profiles;
create policy fied_profiles_read_self_or_admin on public.fied_profiles for select to authenticated
using (user_id=auth.uid() or public.fied_is_admin());
drop policy if exists fied_applications_read_own_or_admin on public.fied_candidate_applications;
create policy fied_applications_read_own_or_admin on public.fied_candidate_applications for select to authenticated
using (user_id=auth.uid() or public.fied_is_admin());
drop policy if exists fied_applications_admin_update on public.fied_candidate_applications;
create policy fied_applications_admin_update on public.fied_candidate_applications for update to authenticated
using (public.fied_is_admin()) with check (public.fied_is_admin());

drop policy if exists fied_courses_read_published_or_admin on public.fied_courses;
create policy fied_courses_read_published_or_admin on public.fied_courses for select to authenticated
using ((is_published=true and public.fied_candidate_is_approved()) or public.fied_is_admin());
drop policy if exists fied_courses_admin_insert on public.fied_courses;
create policy fied_courses_admin_insert on public.fied_courses for insert to authenticated with check (public.fied_is_admin());
drop policy if exists fied_courses_admin_update on public.fied_courses;
create policy fied_courses_admin_update on public.fied_courses for update to authenticated using (public.fied_is_admin()) with check (public.fied_is_admin());
drop policy if exists fied_courses_admin_delete on public.fied_courses;
create policy fied_courses_admin_delete on public.fied_courses for delete to authenticated using (public.fied_is_admin());

drop policy if exists fied_enrollments_read_own_or_admin on public.fied_course_enrollments;
create policy fied_enrollments_read_own_or_admin on public.fied_course_enrollments for select to authenticated using (user_id=auth.uid() or public.fied_is_admin());
drop policy if exists fied_enrollments_admin_manage on public.fied_course_enrollments;
create policy fied_enrollments_admin_manage on public.fied_course_enrollments for all to authenticated using (public.fied_is_admin()) with check (public.fied_is_admin());

drop policy if exists fied_materials_read_allowed on public.fied_course_materials;
create policy fied_materials_read_allowed on public.fied_course_materials for select to authenticated
using (public.fied_is_admin() or (public.fied_candidate_is_approved() and exists(
  select 1 from public.fied_course_enrollments e where e.course_id=fied_course_materials.course_id and e.user_id=auth.uid()
)));
drop policy if exists fied_materials_admin_manage on public.fied_course_materials;
create policy fied_materials_admin_manage on public.fied_course_materials for all to authenticated
using (public.fied_is_admin()) with check (public.fied_is_admin());

drop policy if exists fied_tests_read_allowed on public.fied_tests;
create policy fied_tests_read_allowed on public.fied_tests for select to authenticated
using ((is_published=true and public.fied_candidate_is_approved()) or public.fied_is_admin());
drop policy if exists fied_questions_read_allowed on public.fied_test_questions;
create policy fied_questions_read_allowed on public.fied_test_questions for select to authenticated
using (public.fied_is_admin() or exists (
  select 1 from public.fied_tests t join public.fied_course_enrollments e on e.course_id=t.course_id
  where t.id=fied_test_questions.test_id and t.is_published=true and e.user_id=auth.uid() and public.fied_candidate_is_approved()
));
drop policy if exists fied_answer_keys_admin_only on public.fied_test_answer_keys;
create policy fied_answer_keys_admin_only on public.fied_test_answer_keys for all to authenticated
using (public.fied_is_admin()) with check (public.fied_is_admin());

drop policy if exists fied_attempts_read_own_or_admin on public.fied_test_attempts;
create policy fied_attempts_read_own_or_admin on public.fied_test_attempts for select to authenticated
using (user_id=auth.uid() or public.fied_is_admin());
drop policy if exists fied_certifications_read_own_or_admin on public.fied_certifications;
create policy fied_certifications_read_own_or_admin on public.fied_certifications for select to authenticated
using (user_id=auth.uid() or public.fied_is_admin());

grant usage on schema public to authenticated;
grant select on public.fied_profiles,public.fied_candidate_applications,public.fied_courses,
  public.fied_course_enrollments,public.fied_course_materials,public.fied_tests,
  public.fied_test_questions,public.fied_test_attempts,public.fied_certifications to authenticated;
grant update on public.fied_candidate_applications to authenticated;
grant insert,update,delete on public.fied_courses,public.fied_course_materials,
  public.fied_tests,public.fied_test_questions,public.fied_test_answer_keys,
  public.fied_course_enrollments to authenticated;
grant execute on function public.fied_submit_payment_reference(text) to authenticated;
grant execute on function public.fied_admin_confirm_payment(uuid) to authenticated;
grant execute on function public.fied_admin_review_application(uuid,text,text) to authenticated;
grant execute on function public.fied_submit_test(uuid,jsonb) to authenticated;
grant execute on function public.fied_admin_issue_certificate(uuid) to authenticated;
grant execute on function public.fied_verify_certificate(text) to anon,authenticated;

insert into storage.buckets(id,name,public,file_size_limit,allowed_mime_types)
values ('fied-course-materials','fied-course-materials',false,20971520,
  array['application/pdf','application/vnd.openxmlformats-officedocument.wordprocessingml.document',
  'application/vnd.openxmlformats-officedocument.presentationml.presentation','application/msword',
  'application/vnd.ms-powerpoint','image/png','image/jpeg','video/mp4'])
on conflict(id) do nothing;

drop policy if exists fied_admin_upload_materials on storage.objects;
create policy fied_admin_upload_materials on storage.objects for insert to authenticated
with check (bucket_id='fied-course-materials' and public.fied_is_admin());
drop policy if exists fied_admin_manage_materials on storage.objects;
create policy fied_admin_manage_materials on storage.objects for update to authenticated
using (bucket_id='fied-course-materials' and public.fied_is_admin())
with check (bucket_id='fied-course-materials' and public.fied_is_admin());
drop policy if exists fied_admin_delete_materials on storage.objects;
create policy fied_admin_delete_materials on storage.objects for delete to authenticated
using (bucket_id='fied-course-materials' and public.fied_is_admin());
drop policy if exists fied_read_enrolled_materials on storage.objects;
create policy fied_read_enrolled_materials on storage.objects for select to authenticated
using (bucket_id='fied-course-materials' and public.fied_can_read_material(name));

-- Création du compte administrateur :
-- 1) créer le compte dans Supabase Authentication > Users.
-- 2) remplacer l'adresse ci-dessous par son adresse réelle dans SQL Editor :
-- update public.fied_profiles set role='admin' where email='VOTRE_EMAIL_ADMIN';
-- Ne jamais placer un mot de passe ni la clé service_role dans le code du site.
