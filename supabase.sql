-- Jalankan di Supabase > SQL Editor
create table if not exists public.profiles (
  id uuid primary key references auth.users(id) on delete cascade,
  name text not null,
  email text,
  role text not null default 'pelajar' check (role in ('pelajar','warden','penyelia','pentadbir')),
  hostel text check (hostel in ('Aspura','Aspuri','Wawasan')),
  phone text,
  status text not null default 'aktif',
  created_at timestamptz default now()
);

create or replace function public.handle_new_user()
returns trigger language plpgsql security definer set search_path=public as $$
begin
  insert into public.profiles(id,name,email,role,hostel,phone,status)
  values(new.id,coalesce(new.raw_user_meta_data->>'name','Pengguna'),new.email,
    coalesce(new.raw_user_meta_data->>'role','pelajar'),new.raw_user_meta_data->>'hostel',new.raw_user_meta_data->>'phone',
    case when coalesce(new.raw_user_meta_data->>'role','pelajar')='pelajar' then 'aktif' else 'menunggu' end);
  return new;
end;$$;

drop trigger if exists on_auth_user_created on auth.users;
create trigger on_auth_user_created after insert on auth.users for each row execute procedure public.handle_new_user();

alter table public.profiles enable row level security;
create policy "Pengguna boleh lihat profil sendiri" on public.profiles for select using (auth.uid()=id);
create policy "Pengguna boleh kemas kini profil sendiri" on public.profiles for update using (auth.uid()=id);

-- Jadual operasi asas
create table if not exists public.complaints (
 id bigint generated always as identity primary key,
 user_id uuid references auth.users(id), title text not null, category text, description text not null,
 hostel text, status text default 'Baharu', created_at timestamptz default now()
);
create table if not exists public.daily_reports (
 id bigint generated always as identity primary key,
 user_id uuid references auth.users(id), hostel text, shift text, attendance text, condition text, notes text,
 created_at timestamptz default now()
);
create table if not exists public.announcements (
 id bigint generated always as identity primary key,
 user_id uuid references auth.users(id), title text not null, content text not null, created_at timestamptz default now()
);
alter table public.complaints enable row level security;
alter table public.daily_reports enable row level security;
alter table public.announcements enable row level security;
create policy "Aduan boleh dibaca pengguna login" on public.complaints for select to authenticated using (true);
create policy "Pengguna boleh buat aduan" on public.complaints for insert to authenticated with check (auth.uid()=user_id);
create policy "Laporan boleh dibaca pengguna login" on public.daily_reports for select to authenticated using (true);
create policy "Pengguna login boleh tambah laporan" on public.daily_reports for insert to authenticated with check (auth.uid()=user_id);
create policy "Pengumuman boleh dibaca pengguna login" on public.announcements for select to authenticated using (true);
create policy "Pengguna login boleh tambah pengumuman" on public.announcements for insert to authenticated with check (auth.uid()=user_id);
