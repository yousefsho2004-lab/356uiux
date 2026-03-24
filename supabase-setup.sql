-- ══════════════════════════════════════════════════
-- 365 UI/UX — Supabase SQL Setup (نسخة محدّثة)
-- افتح Supabase → SQL Editor → New Query
-- انسخ كل الكود ده والصقه ثم اضغط Run
-- ══════════════════════════════════════════════════

-- 1. إنشاء الجداول
CREATE TABLE IF NOT EXISTS admin_users (
  id           uuid PRIMARY KEY DEFAULT gen_random_uuid(),
  email        text UNIQUE NOT NULL,
  name         text,
  plan         text DEFAULT 'free',
  status       text DEFAULT 'active',
  country      text DEFAULT 'EG',
  completions  int DEFAULT 0,
  total_paid   numeric DEFAULT 0,
  created_at   timestamptz DEFAULT now()
);

CREATE TABLE IF NOT EXISTS admin_payments (
  id           uuid PRIMARY KEY DEFAULT gen_random_uuid(),
  user_name    text,
  user_email   text,
  amount       numeric NOT NULL,
  plan         text,
  method       text DEFAULT 'Stripe',
  status       text DEFAULT 'paid',
  country_flag text DEFAULT '🇪🇬',
  created_at   timestamptz DEFAULT now()
);

CREATE TABLE IF NOT EXISTS admin_codes (
  id         uuid PRIMARY KEY DEFAULT gen_random_uuid(),
  code       text UNIQUE NOT NULL,
  discount   numeric NOT NULL,
  type       text DEFAULT 'percent',
  uses       int DEFAULT 0,
  max_uses   int DEFAULT 100,
  active     boolean DEFAULT true,
  expiry     date,
  revenue    numeric DEFAULT 0,
  created_at timestamptz DEFAULT now()
);

CREATE TABLE IF NOT EXISTS admin_jobs (
  id         uuid PRIMARY KEY DEFAULT gen_random_uuid(),
  company    text NOT NULL,
  role       text NOT NULL,
  salary     text,
  type       text DEFAULT 'Full-time',
  remote     boolean DEFAULT false,
  active     boolean DEFAULT true,
  created_at timestamptz DEFAULT now()
);

-- 2. تفعيل Row Level Security
ALTER TABLE admin_users    ENABLE ROW LEVEL SECURITY;
ALTER TABLE admin_payments ENABLE ROW LEVEL SECURITY;
ALTER TABLE admin_codes    ENABLE ROW LEVEL SECURITY;
ALTER TABLE admin_jobs     ENABLE ROW LEVEL SECURITY;

-- 3. حذف القديم (يمنع خطأ التكرار)
DROP POLICY IF EXISTS "anon_all" ON admin_users;
DROP POLICY IF EXISTS "anon_all" ON admin_payments;
DROP POLICY IF EXISTS "anon_all" ON admin_codes;
DROP POLICY IF EXISTS "anon_all" ON admin_jobs;

-- 4. إنشاء policies جديدة
CREATE POLICY "anon_all" ON admin_users    FOR ALL USING (true) WITH CHECK (true);
CREATE POLICY "anon_all" ON admin_payments FOR ALL USING (true) WITH CHECK (true);
CREATE POLICY "anon_all" ON admin_codes    FOR ALL USING (true) WITH CHECK (true);
CREATE POLICY "anon_all" ON admin_jobs     FOR ALL USING (true) WITH CHECK (true);

-- ✅ تم! يمكنك الآن استخدام اللوحة
