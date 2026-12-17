alter table public.books enable row level security;
alter table public.shelves enable row level security;

drop policy if exists books_read_own on public.books;
drop policy if exists books_read_own_guard on public.books;
drop policy if exists books_admin_insert on public.books;
drop policy if exists books_admin_insert_guard on public.books;
drop policy if exists books_admin_update on public.books;
drop policy if exists books_admin_update_guard on public.books;
drop policy if exists books_admin_delete on public.books;
drop policy if exists books_admin_delete_guard on public.books;

create policy books_read_own
on public.books for select to authenticated
using (user_id = (select auth.uid()));

create policy books_read_own_guard
on public.books as restrictive for select to authenticated
using (user_id = (select auth.uid()));

create policy books_admin_insert
on public.books for insert to authenticated
with check (
  user_id = (select auth.uid())
  and (select auth.jwt() -> 'app_metadata' ->> 'role') = 'admin'
);

create policy books_admin_insert_guard
on public.books as restrictive for insert to authenticated
with check (
  user_id = (select auth.uid())
  and (select auth.jwt() -> 'app_metadata' ->> 'role') = 'admin'
);

create policy books_admin_update
on public.books for update to authenticated
using (
  user_id = (select auth.uid())
  and (select auth.jwt() -> 'app_metadata' ->> 'role') = 'admin'
)
with check (
  user_id = (select auth.uid())
  and (select auth.jwt() -> 'app_metadata' ->> 'role') = 'admin'
);

create policy books_admin_update_guard
on public.books as restrictive for update to authenticated
using (
  user_id = (select auth.uid())
  and (select auth.jwt() -> 'app_metadata' ->> 'role') = 'admin'
)
with check (
  user_id = (select auth.uid())
  and (select auth.jwt() -> 'app_metadata' ->> 'role') = 'admin'
);

create policy books_admin_delete
on public.books for delete to authenticated
using (
  user_id = (select auth.uid())
  and (select auth.jwt() -> 'app_metadata' ->> 'role') = 'admin'
);

create policy books_admin_delete_guard
on public.books as restrictive for delete to authenticated
using (
  user_id = (select auth.uid())
  and (select auth.jwt() -> 'app_metadata' ->> 'role') = 'admin'
);

drop policy if exists shelves_read_own on public.shelves;
drop policy if exists shelves_read_own_guard on public.shelves;
drop policy if exists shelves_admin_insert on public.shelves;
drop policy if exists shelves_admin_insert_guard on public.shelves;
drop policy if exists shelves_admin_update on public.shelves;
drop policy if exists shelves_admin_update_guard on public.shelves;
drop policy if exists shelves_admin_delete on public.shelves;
drop policy if exists shelves_admin_delete_guard on public.shelves;

create policy shelves_read_own
on public.shelves for select to authenticated
using (user_id = (select auth.uid()));

create policy shelves_read_own_guard
on public.shelves as restrictive for select to authenticated
using (user_id = (select auth.uid()));

create policy shelves_admin_insert
on public.shelves for insert to authenticated
with check (
  user_id = (select auth.uid())
  and (select auth.jwt() -> 'app_metadata' ->> 'role') = 'admin'
);

create policy shelves_admin_insert_guard
on public.shelves as restrictive for insert to authenticated
with check (
  user_id = (select auth.uid())
  and (select auth.jwt() -> 'app_metadata' ->> 'role') = 'admin'
);

create policy shelves_admin_update
on public.shelves for update to authenticated
using (
  user_id = (select auth.uid())
  and (select auth.jwt() -> 'app_metadata' ->> 'role') = 'admin'
)
with check (
  user_id = (select auth.uid())
  and (select auth.jwt() -> 'app_metadata' ->> 'role') = 'admin'
);

create policy shelves_admin_update_guard
on public.shelves as restrictive for update to authenticated
using (
  user_id = (select auth.uid())
  and (select auth.jwt() -> 'app_metadata' ->> 'role') = 'admin'
)
with check (
  user_id = (select auth.uid())
  and (select auth.jwt() -> 'app_metadata' ->> 'role') = 'admin'
);

create policy shelves_admin_delete
on public.shelves for delete to authenticated
using (
  user_id = (select auth.uid())
  and (select auth.jwt() -> 'app_metadata' ->> 'role') = 'admin'
);

create policy shelves_admin_delete_guard
on public.shelves as restrictive for delete to authenticated
using (
  user_id = (select auth.uid())
  and (select auth.jwt() -> 'app_metadata' ->> 'role') = 'admin'
);

alter table storage.objects enable row level security;

drop policy if exists book_covers_admin_insert on storage.objects;
drop policy if exists book_covers_admin_insert_guard on storage.objects;
drop policy if exists book_covers_admin_update on storage.objects;
drop policy if exists book_covers_admin_update_guard on storage.objects;
drop policy if exists book_covers_admin_delete on storage.objects;
drop policy if exists book_covers_admin_delete_guard on storage.objects;

create policy book_covers_admin_insert
on storage.objects for insert to authenticated
with check (
  bucket_id = 'book-covers'
  and (storage.foldername(name))[1] = (select auth.uid())::text
  and (select auth.jwt() -> 'app_metadata' ->> 'role') = 'admin'
);

create policy book_covers_admin_insert_guard
on storage.objects as restrictive for insert to authenticated
with check (
  bucket_id = 'book-covers'
  and (storage.foldername(name))[1] = (select auth.uid())::text
  and (select auth.jwt() -> 'app_metadata' ->> 'role') = 'admin'
);

create policy book_covers_admin_update
on storage.objects for update to authenticated
using (
  bucket_id = 'book-covers'
  and (storage.foldername(name))[1] = (select auth.uid())::text
  and (select auth.jwt() -> 'app_metadata' ->> 'role') = 'admin'
)
with check (
  bucket_id = 'book-covers'
  and (storage.foldername(name))[1] = (select auth.uid())::text
  and (select auth.jwt() -> 'app_metadata' ->> 'role') = 'admin'
);

create policy book_covers_admin_update_guard
on storage.objects as restrictive for update to authenticated
using (
  bucket_id = 'book-covers'
  and (storage.foldername(name))[1] = (select auth.uid())::text
  and (select auth.jwt() -> 'app_metadata' ->> 'role') = 'admin'
)
with check (
  bucket_id = 'book-covers'
  and (storage.foldername(name))[1] = (select auth.uid())::text
  and (select auth.jwt() -> 'app_metadata' ->> 'role') = 'admin'
);

create policy book_covers_admin_delete
on storage.objects for delete to authenticated
using (
  bucket_id = 'book-covers'
  and (storage.foldername(name))[1] = (select auth.uid())::text
  and (select auth.jwt() -> 'app_metadata' ->> 'role') = 'admin'
);

create policy book_covers_admin_delete_guard
on storage.objects as restrictive for delete to authenticated
using (
  bucket_id = 'book-covers'
  and (storage.foldername(name))[1] = (select auth.uid())::text
  and (select auth.jwt() -> 'app_metadata' ->> 'role') = 'admin'
);
