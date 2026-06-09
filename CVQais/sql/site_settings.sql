-- Buat tabel site_settings untuk menyimpan konfigurasi CMS
create table site_settings (
  id int primary key default 1,
  github_url text,
  linkedin_url text,
  twitter_url text,
  hero_title text default 'Halo, Saya Qais!',
  hero_description text default 'Seorang pengembang web yang senang membangun sesuatu yang bermanfaat.',
  hero_image text,
  site_name text default 'CVQais',
  updated_at timestamptz default now()
);

-- Buat kebijakan keamanan agar publik bisa membaca settings
alter table site_settings enable row level security;
create policy "Public can read" on site_settings for select using (true);
create policy "Only admin can edit" on site_settings for update using (auth.role() = 'authenticated');

-- Insert data default
insert into site_settings (id, github_url, hero_title, hero_description) values
(1, 'https://github.com/QaisYudha-Pr', 'Halo, Saya Qais! 👋', 'Seorang pengembang web yang senang membangun sesuatu yang bermanfaat. Ini adalah portfolio berbasis CMS yang dikelola menggunakan Supabase.');
