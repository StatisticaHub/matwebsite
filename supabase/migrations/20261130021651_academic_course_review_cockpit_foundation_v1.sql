begin;

create table if not exists public.academic_course_release_checks (
  id uuid primary key default gen_random_uuid(),

  created_at timestamptz not null default now(),
  updated_at timestamptz not null default now(),

  course_id uuid not null
    references public.academic_courses(id)
    on delete cascade,

  check_key text not null,
  check_label text not null,

  status text not null default 'pending'
    check (
      status in (
        'pending',
        'passed',
        'failed'
      )
    ),

  note text,

  reviewed_by_user_id uuid,
  reviewed_by_email text,
  reviewed_at timestamptz,

  unique(course_id, check_key)
);


alter table public.academic_course_release_checks
  enable row level security;


revoke all
on table public.academic_course_release_checks
from anon, authenticated;


grant select, insert, update, delete
on table public.academic_course_release_checks
to service_role;


create index if not exists
  academic_course_release_checks_course_idx
on public.academic_course_release_checks(
  course_id,
  status
);


comment on table public.academic_course_release_checks is
  'Manual release checks for the MAT Academic Course Review Cockpit.';


insert into public.academic_course_release_checks (
  course_id,
  check_key,
  check_label,
  status
)
select
  c.id,
  checks.check_key,
  checks.check_label,
  'pending'
from public.academic_courses c
cross join (
  values
    (
      'academic_qa',
      'Academic QA'
    ),
    (
      'mobile_rendering',
      'Mobile rendering'
    )
) as checks(
  check_key,
  check_label
)
on conflict (
  course_id,
  check_key
)
do nothing;


create or replace function
public.mat_academic_course_release_report(
  p_course_id uuid
)
returns jsonb
language plpgsql
security invoker
set search_path = ''
as $$
declare
  v_code text;
  v_course_status text;

  v_modules integer := 0;
  v_modules_review integer := 0;

  v_lessons integer := 0;
  v_lessons_review integer := 0;

  v_sections integer := 0;
  v_sections_review integer := 0;
  v_lessons_missing_sections integer := 0;

  v_ti integer := 0;
  v_ti_review integer := 0;
  v_lessons_missing_ti integer := 0;

  v_assessments integer := 0;
  v_assessments_review integer := 0;
  v_assessments_missing_questions integer := 0;

  v_questions integer := 0;
  v_questions_review integer := 0;

  v_solutions integer := 0;
  v_quality_ready integer := 0;

  v_academic_qa boolean := false;
  v_mobile_rendering boolean := false;

  v_ready boolean := false;
begin

  select
    c.code,
    c.lifecycle_status
  into
    v_code,
    v_course_status
  from public.academic_courses c
  where c.id = p_course_id;


  if v_code is null then
    raise exception
      'Academic course not found.';
  end if;


  select
    count(*),
    count(*) filter (
      where m.lifecycle_status = 'review'
    )
  into
    v_modules,
    v_modules_review
  from public.academic_course_modules m
  where m.course_id = p_course_id;


  select
    count(*),
    count(*) filter (
      where l.lifecycle_status = 'review'
    )
  into
    v_lessons,
    v_lessons_review
  from public.academic_lessons l
  join public.academic_course_modules m
    on m.id = l.module_id
  where m.course_id = p_course_id;


  select
    count(*),
    count(*) filter (
      where s.lifecycle_status = 'review'
    )
  into
    v_sections,
    v_sections_review
  from public.academic_lesson_sections s
  join public.academic_lessons l
    on l.id = s.lesson_id
  join public.academic_course_modules m
    on m.id = l.module_id
  where m.course_id = p_course_id;


  select count(*)
  into v_lessons_missing_sections
  from public.academic_lessons l
  join public.academic_course_modules m
    on m.id = l.module_id
  where m.course_id = p_course_id
    and not exists (
      select 1
      from public.academic_lesson_sections s
      where s.lesson_id = l.id
    );


  select
    count(*),
    count(*) filter (
      where ti.lifecycle_status = 'review'
    )
  into
    v_ti,
    v_ti_review
  from public.academic_teaching_intelligence ti
  join public.academic_lessons l
    on l.id = ti.lesson_id
  join public.academic_course_modules m
    on m.id = l.module_id
  where m.course_id = p_course_id;


  select count(*)
  into v_lessons_missing_ti
  from public.academic_lessons l
  join public.academic_course_modules m
    on m.id = l.module_id
  where m.course_id = p_course_id
    and not exists (
      select 1
      from public.academic_teaching_intelligence ti
      where ti.lesson_id = l.id
    );


  select
    count(*),
    count(*) filter (
      where a.lifecycle_status = 'review'
    )
  into
    v_assessments,
    v_assessments_review
  from public.academic_course_assessments a
  where a.course_id = p_course_id;


  select count(*)
  into v_assessments_missing_questions
  from public.academic_course_assessments a
  where a.course_id = p_course_id
    and not exists (
      select 1
      from public.academic_course_assessment_questions aq
      where aq.assessment_id = a.id
    );


  select
    count(distinct q.id),
    count(distinct q.id) filter (
      where q.lifecycle_status = 'review'
    )
  into
    v_questions,
    v_questions_review
  from public.academic_course_assessments a
  join public.academic_course_assessment_questions aq
    on aq.assessment_id = a.id
  join public.academic_questions q
    on q.id = aq.question_id
  where a.course_id = p_course_id;


  select count(
    distinct s.question_id
  )
  into v_solutions
  from public.academic_question_solutions s
  where s.question_id in (
    select distinct
      aq.question_id
    from public.academic_course_assessments a
    join public.academic_course_assessment_questions aq
      on aq.assessment_id = a.id
    where a.course_id = p_course_id
  );


  select count(
    distinct q.id
  )
  into v_quality_ready
  from public.academic_course_assessments a
  join public.academic_course_assessment_questions aq
    on aq.assessment_id = a.id
  join public.academic_questions q
    on q.id = aq.question_id
  where a.course_id = p_course_id
    and coalesce(
      (
        public.mat_academic_question_quality_report(
          q.id
        )
        ->> 'ready'
      )::boolean,
      false
    );


  select exists (
    select 1
    from public.academic_course_release_checks r
    where r.course_id = p_course_id
      and r.check_key = 'academic_qa'
      and r.status = 'passed'
  )
  into v_academic_qa;


  select exists (
    select 1
    from public.academic_course_release_checks r
    where r.course_id = p_course_id
      and r.check_key = 'mobile_rendering'
      and r.status = 'passed'
  )
  into v_mobile_rendering;


  v_ready :=
       v_course_status = 'review'

   and v_modules > 0
   and v_modules_review = v_modules

   and v_lessons > 0
   and v_lessons_review = v_lessons

   and v_sections > 0
   and v_sections_review = v_sections
   and v_lessons_missing_sections = 0

   and v_ti > 0
   and v_ti_review = v_ti
   and v_lessons_missing_ti = 0

   and v_assessments > 0
   and v_assessments_review = v_assessments
   and v_assessments_missing_questions = 0

   and v_questions > 0
   and v_questions_review = v_questions

   and v_solutions = v_questions
   and v_quality_ready = v_questions

   and v_academic_qa
   and v_mobile_rendering;


  return jsonb_build_object(

    'course_id',
    p_course_id,

    'code',
    v_code,

    'lifecycle_status',
    v_course_status,

    'counts',
    jsonb_build_object(

      'modules',
      v_modules,

      'modules_review',
      v_modules_review,

      'lessons',
      v_lessons,

      'lessons_review',
      v_lessons_review,

      'sections',
      v_sections,

      'sections_review',
      v_sections_review,

      'lessons_missing_sections',
      v_lessons_missing_sections,

      'teaching_intelligence',
      v_ti,

      'teaching_intelligence_review',
      v_ti_review,

      'lessons_missing_teaching_intelligence',
      v_lessons_missing_ti,

      'assessments',
      v_assessments,

      'assessments_review',
      v_assessments_review,

      'assessments_missing_questions',
      v_assessments_missing_questions,

      'questions',
      v_questions,

      'questions_review',
      v_questions_review,

      'solutions',
      v_solutions,

      'quality_ready_questions',
      v_quality_ready
    ),

    'gates',
    jsonb_build_object(

      'course_review',
      v_course_status = 'review',

      'modules_review',
      v_modules > 0
      and v_modules_review = v_modules,

      'lessons_review',
      v_lessons > 0
      and v_lessons_review = v_lessons,

      'sections_complete',
      v_sections > 0
      and v_sections_review = v_sections
      and v_lessons_missing_sections = 0,

      'teaching_intelligence_complete',
      v_ti > 0
      and v_ti_review = v_ti
      and v_lessons_missing_ti = 0,

      'assessments_review',
      v_assessments > 0
      and v_assessments_review = v_assessments
      and v_assessments_missing_questions = 0,

      'questions_review',
      v_questions > 0
      and v_questions_review = v_questions,

      'solutions_complete',
      v_questions > 0
      and v_solutions = v_questions,

      'quality_ready',
      v_questions > 0
      and v_quality_ready = v_questions,

      'academic_qa',
      v_academic_qa,

      'mobile_rendering',
      v_mobile_rendering
    ),

    'ready_to_approve',
    v_ready
  );

end;
$$;


revoke execute
on function
  public.mat_academic_course_release_report(uuid)
from public, anon, authenticated;


grant execute
on function
  public.mat_academic_course_release_report(uuid)
to service_role;


comment on function
  public.mat_academic_course_release_report(uuid)
is
  'Returns automatic and manual readiness gates for the MAT Academic Course Review Cockpit.';


commit;
