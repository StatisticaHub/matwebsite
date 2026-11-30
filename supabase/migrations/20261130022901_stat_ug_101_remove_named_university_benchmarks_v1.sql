begin;

update public.academic_courses
set
  benchmark_note =
    'The curriculum has been developed using established undergraduate probability and statistics teaching standards as reference points for breadth, depth, mathematical rigor and progression.'
where code = 'STAT-UG-101';

do $verify$
declare
  v_count integer;
begin
  select count(*)
  into v_count
  from public.academic_courses
  where code = 'STAT-UG-101'
    and benchmark_note =
      'The curriculum has been developed using established undergraduate probability and statistics teaching standards as reference points for breadth, depth, mathematical rigor and progression.';

  if v_count <> 1 then
    raise exception
      'STAT-UG-101 benchmark update failed: expected 1 matching course, found %.',
      v_count;
  end if;
end;
$verify$;

commit;
