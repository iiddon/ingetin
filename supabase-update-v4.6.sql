-- Ingetin v4.6: ikon profil, nomor WhatsApp teman, ringkasan mingguan
-- Jalankan sekali di Supabase > SQL Editor > New query > Run. Aman dijalankan ulang.

-- 1) Ikon profil: ikonmu sendiri (terlihat teman) & ikon yang kamu pilihkan untuk teman
alter table public.profiles add column if not exists avatar text;
alter table public.people add column if not exists avatar text;

-- 2) Nomor WhatsApp teman (untuk tombol "Kirim ucapan" di notifikasi ulang tahun)
alter table public.people add column if not exists phone text;

-- 3) Ringkasan mingguan: hari & jam kirim
alter table public.push_prefs add column if not exists weekly jsonb;
