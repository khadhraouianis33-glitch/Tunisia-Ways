-- Tunisia Ways partner onboarding. Run against a staging database first.
-- Existing partner accounts/listings and customer bookings are preserved.
begin;
alter table public.partner_accounts
 add column if not exists application_id uuid references public.partner_applications(id);
create unique index if not exists partner_accounts_application_unique
 on public.partner_accounts(application_id) where application_id is not null;
create index if not exists partner_listings_owner_idx on public.partner_listings(owner_id);

-- Application and account access remains administrator-only; a partner
-- retains the existing self-read policy. Never grant account writes to anon.
grant insert (user_id,business_name,application_id,active) on public.partner_accounts to authenticated;
grant update (active) on public.partner_accounts to authenticated;
drop policy if exists "Admins can see partner memberships" on public.partner_accounts;
create policy "Admins can see partner memberships" on public.partner_accounts
 for select to authenticated
 using (exists (select 1 from public.admin_users a where a.user_id=(select auth.uid())));
drop policy if exists "Admins can activate approved applications" on public.partner_accounts;
create policy "Admins can activate approved applications" on public.partner_accounts
 for insert to authenticated
 with check (
   exists (select 1 from public.admin_users a where a.user_id=(select auth.uid()))
   and active and application_id is not null
   and exists (select 1 from public.partner_applications p
       where p.id=application_id and p.status='approved' and p.business_name=partner_accounts.business_name)
 );
drop policy if exists "Admins can suspend or restore partners" on public.partner_accounts;
create policy "Admins can suspend or restore partners" on public.partner_accounts
 for update to authenticated
 using (exists (select 1 from public.admin_users a where a.user_id=(select auth.uid())))
 with check (
   exists (select 1 from public.admin_users a where a.user_id=(select auth.uid()))
   and (not active or (application_id is not null and exists (
     select 1 from public.partner_applications p where p.id=application_id and p.status='approved'
   )))
 );
-- Prevent ordinary status updates from rejecting an activated application.
-- Suspend the linked membership before changing its approval status.
drop policy if exists "Suspend linked membership before revoking approval" on public.partner_applications;
create policy "Suspend linked membership before revoking approval" on public.partner_applications
 as restrictive for update to authenticated
 using (true)
 with check (
   status='approved' or not exists (select 1 from public.partner_accounts pa
   where pa.application_id=partner_applications.id and pa.active)
 );
commit;
