create extension if not exists pgcrypto;

create type subscription_tier as enum ('free', 'pro', 'family');
create type guardian_link_status as enum ('pending', 'active', 'revoked');
create type check_input_type as enum ('text', 'screenshot', 'link', 'phone_number', 'call_log');
create type check_verdict as enum ('safe', 'suspicious', 'likely_scam');
create type report_target as enum ('bank', 'authority', 'sender_decline');
create type report_status as enum ('draft', 'sent_by_user');
create type community_report_type as enum ('phone_number', 'domain', 'pattern');
create type protection_platform as enum ('ios', 'android');

create table profiles (
  id uuid primary key references auth.users(id) on delete cascade,
  display_name text not null,
  phone_number text,
  locale text not null default 'en',
  subscription_tier subscription_tier not null default 'free',
  created_at timestamptz not null default now()
);

create table guardian_links (
  id uuid primary key default gen_random_uuid(),
  guardian_user_id uuid not null references auth.users(id) on delete cascade,
  protected_user_id uuid not null references auth.users(id) on delete cascade,
  status guardian_link_status not null default 'pending',
  detail_sharing_enabled boolean not null default false,
  consent_confirmed_at timestamptz,
  created_at timestamptz not null default now(),
  constraint guardian_links_no_self_link check (guardian_user_id <> protected_user_id)
);

create table checks (
  id uuid primary key default gen_random_uuid(),
  user_id uuid not null references auth.users(id) on delete cascade,
  input_type check_input_type not null,
  input_summary text not null,
  verdict check_verdict not null,
  confidence numeric(4,3) not null check (confidence >= 0 and confidence <= 1),
  scam_type text,
  reasoning text[] not null default '{}',
  recommended_actions text[] not null default '{}',
  created_at timestamptz not null default now()
);

create table reports (
  id uuid primary key default gen_random_uuid(),
  check_id uuid not null references checks(id) on delete cascade,
  user_id uuid not null references auth.users(id) on delete cascade,
  target report_target not null,
  content text not null,
  status report_status not null default 'draft',
  created_at timestamptz not null default now()
);

create table community_scam_reports (
  id uuid primary key default gen_random_uuid(),
  reporter_user_id uuid references auth.users(id) on delete set null,
  type community_report_type not null,
  value text not null,
  scam_type text,
  report_count integer not null default 1 check (report_count > 0),
  created_at timestamptz not null default now(),
  unique (type, value, scam_type)
);

create table protection_status (
  id uuid primary key default gen_random_uuid(),
  user_id uuid not null references auth.users(id) on delete cascade,
  platform protection_platform not null,
  sms_filter_enabled boolean not null default false,
  call_screening_enabled boolean not null default false,
  last_number_list_sync_at timestamptz,
  created_at timestamptz not null default now(),
  unique (user_id, platform)
);

alter table profiles enable row level security;
alter table guardian_links enable row level security;
alter table checks enable row level security;
alter table reports enable row level security;
alter table community_scam_reports enable row level security;
alter table protection_status enable row level security;

create policy "profiles read own" on profiles for select using (auth.uid() = id);
create policy "profiles write own" on profiles for all using (auth.uid() = id) with check (auth.uid() = id);

create policy "guardian links participants read" on guardian_links
for select using (auth.uid() in (guardian_user_id, protected_user_id));
create policy "guardian links create own invite" on guardian_links
for insert with check (auth.uid() = guardian_user_id or auth.uid() = protected_user_id);
create policy "guardian links update participants" on guardian_links
for update using (auth.uid() in (guardian_user_id, protected_user_id))
with check (auth.uid() in (guardian_user_id, protected_user_id));

create policy "checks owner read" on checks for select using (auth.uid() = user_id);
create policy "checks active guardian scoped read" on checks for select using (
  exists (
    select 1 from guardian_links gl
    where gl.guardian_user_id = auth.uid()
      and gl.protected_user_id = checks.user_id
      and gl.status = 'active'
      and gl.consent_confirmed_at is not null
  )
);
create policy "checks owner insert" on checks for insert with check (auth.uid() = user_id);
create policy "checks owner delete" on checks for delete using (auth.uid() = user_id);

create policy "reports owner read" on reports for select using (auth.uid() = user_id);
create policy "reports owner write" on reports for all using (auth.uid() = user_id) with check (auth.uid() = user_id);

create policy "community reports public aggregate read" on community_scam_reports for select using (true);
create policy "community reports insert own or anonymous" on community_scam_reports
for insert with check (reporter_user_id is null or reporter_user_id = auth.uid());

create policy "protection owner read" on protection_status for select using (auth.uid() = user_id);
create policy "protection owner write" on protection_status for all using (auth.uid() = user_id) with check (auth.uid() = user_id);
