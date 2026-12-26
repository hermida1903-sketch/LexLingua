-- Run once as project administrator in Supabase SQL Editor.
-- Create a dedicated login role and store its generated password securely.
create role lexlingua_keepalive login password 'REPLACE_WITH_LONG_RANDOM_PASSWORD';
grant usage on schema public to lexlingua_keepalive;
create or replace function public.keepalive()
returns integer language sql security invoker
set search_path = pg_catalog
as $$ select 1 $$;
revoke all on function public.keepalive() from public;
grant execute on function public.keepalive() to lexlingua_keepalive;
-- Configure SUPABASE_KEEPALIVE_DB_URL as a GitHub Actions secret using
-- the dedicated role and the Supabase session pooler connection string.
-- Do not commit passwords. Require TLS (sslmode=require).
