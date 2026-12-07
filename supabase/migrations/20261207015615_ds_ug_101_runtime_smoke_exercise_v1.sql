-- ============================================================
-- DS-UG-101
-- Interactive runtime smoke exercise v1
--
-- Lesson 2
-- Python & R: Consoles, Scripts and Execution
--
-- Validates:
--   DS architecture
--   academic_code_exercises
--   Python starter execution
--   R starter execution
--   student lesson-reader integration
-- ============================================================

begin;


do $preflight$
declare
  v_course_id uuid;
  v_lesson_id uuid;
begin

  select c.id
  into v_course_id
  from public.academic_courses c
  where c.id =
    '7188a06a-215f-43d6-b5e9-14e25a8872b6'::uuid
    and c.code = 'DS-UG-101';

  if v_course_id is null then
    raise exception
      'DS-UG-101 architecture is not installed.';
  end if;


  select l.id
  into v_lesson_id
  from public.academic_lessons l
  join public.academic_course_modules m
    on m.id = l.module_id
  where m.course_id = v_course_id
    and l.lesson_number = 2
    and l.slug = 'ds-ug-101-l02';

  if v_lesson_id is null then
    raise exception
      'DS-UG-101 Lesson 2 not found.';
  end if;


  if exists (
    select 1
    from public.academic_code_exercises e
    where e.lesson_id = v_lesson_id
      and e.slug = 'python-r-console-smoke-test'
  ) then
    raise exception
      'DS-UG-101 runtime smoke exercise already exists.';
  end if;

end;
$preflight$;


insert into public.academic_code_exercises
(
  lesson_id,
  section_id,
  slug,
  title,
  instructions,
  allow_python,
  allow_r,
  default_language,
  python_starter_code,
  r_starter_code,
  expected_output,
  package_manifest,
  execution_timeout_ms,
  lifecycle_status,
  sort_order
)
select
  l.id,
  null,
  'python-r-console-smoke-test',
  'Try the Python and R consoles',
  'Run the starter program in Python, then switch to R and run the equivalent program. Change the values and run each version again. Notice that the syntax differs while the computational idea remains the same.',
  true,
  true,
  'python',

$python$
numbers = [2, 4, 6, 8]

mean_value = sum(numbers) / len(numbers)

print("Numbers:", numbers)
print("Mean:", mean_value)

mean_value
$python$,

$r$
numbers <- c(2, 4, 6, 8)

mean_value <- mean(numbers)

print(numbers)
print(paste("Mean:", mean_value))

mean_value
$r$,

  'The arithmetic mean is 5.',
  '{}'::jsonb,
  15000,
  'draft',
  10

from public.academic_lessons l
join public.academic_course_modules m
  on m.id = l.module_id
where m.course_id =
  '7188a06a-215f-43d6-b5e9-14e25a8872b6'::uuid
  and l.lesson_number = 2
  and l.slug = 'ds-ug-101-l02';


do $verify$
declare
  v_count integer;
begin

  select count(*)
  into v_count
  from public.academic_code_exercises e
  join public.academic_lessons l
    on l.id = e.lesson_id
  join public.academic_course_modules m
    on m.id = l.module_id
  where m.course_id =
    '7188a06a-215f-43d6-b5e9-14e25a8872b6'::uuid
    and l.lesson_number = 2
    and e.slug =
      'python-r-console-smoke-test'
    and e.allow_python = true
    and e.allow_r = true;

  if v_count <> 1 then
    raise exception
      'Expected one DS-UG-101 runtime smoke exercise, found %',
      v_count;
  end if;

end;
$verify$;


commit;
