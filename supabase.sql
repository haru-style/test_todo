-- Supabase 대시보드 > SQL Editor 에 붙여넣고 Run 하세요.
create table if not exists public.events (
  id uuid primary key default gen_random_uuid(),
  user_id uuid not null default auth.uid() references auth.users on delete cascade,
  title text not null check (char_length(title) between 1 and 100),
  date date not null,
  time time,
  category text not null default 'work' check (category in ('work','personal','health','study')),
  created_at timestamptz not null default now()
);

create index if not exists events_user_date on public.events (user_id, date);

-- 로그인한 사용자에게 테이블 사용 권한 부여 (최근 프로젝트는 자동으로 주지 않음)
grant select, insert, update, delete on public.events to authenticated;

-- 행 수준 보안: 각 사용자는 자기 일정만 보고/추가/수정/삭제할 수 있음
alter table public.events enable row level security;

drop policy if exists "own events" on public.events;
create policy "own events" on public.events
  for all to authenticated
  using (auth.uid() = user_id)
  with check (auth.uid() = user_id);
