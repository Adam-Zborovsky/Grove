-- MASTER RESET & SETUP SCRIPT
-- Run this in the Supabase SQL Editor to initialize all tables and seed data

-- 1. EXTENSIONS
CREATE EXTENSION IF NOT EXISTS "uuid-ossp";

-- 2. TABLES
CREATE TABLE IF NOT EXISTS profiles (
  id UUID PRIMARY KEY REFERENCES auth.users(id) ON DELETE CASCADE,
  display_name TEXT NOT NULL,
  avatar_url TEXT,
  rhythm_type TEXT NOT NULL DEFAULT 'steadyRiser',
  gardener_level INT NOT NULL DEFAULT 1,
  total_growth_points INT NOT NULL DEFAULT 0,
  timezone TEXT NOT NULL DEFAULT 'UTC',
  created_at TIMESTAMPTZ NOT NULL DEFAULT NOW(),
  updated_at TIMESTAMPTZ NOT NULL DEFAULT NOW()
);

CREATE TABLE IF NOT EXISTS plants (
  id UUID PRIMARY KEY DEFAULT uuid_generate_v4(),
  user_id UUID REFERENCES profiles(id) ON DELETE CASCADE NOT NULL,
  category TEXT NOT NULL,
  plant_type TEXT NOT NULL,
  growth_stage INT NOT NULL DEFAULT 0,
  health_score NUMERIC(5,2) NOT NULL DEFAULT 50.00,
  current_streak INT NOT NULL DEFAULT 0,
  longest_streak INT NOT NULL DEFAULT 0,
  total_activities INT NOT NULL DEFAULT 0,
  level INT NOT NULL DEFAULT 1,
  last_watered TIMESTAMPTZ,
  created_at TIMESTAMPTZ NOT NULL DEFAULT NOW()
);

CREATE TABLE IF NOT EXISTS activities (
  id UUID PRIMARY KEY DEFAULT uuid_generate_v4(),
  user_id UUID REFERENCES profiles(id) ON DELETE CASCADE,
  name TEXT NOT NULL,
  category TEXT NOT NULL,
  activity_type TEXT NOT NULL,
  default_duration INT,
  default_target INT,
  growth_points INT NOT NULL DEFAULT 10,
  is_system BOOLEAN NOT NULL DEFAULT FALSE,
  created_at TIMESTAMPTZ NOT NULL DEFAULT NOW()
);

CREATE TABLE IF NOT EXISTS routines (
  id UUID PRIMARY KEY DEFAULT uuid_generate_v4(),
  user_id UUID REFERENCES profiles(id) ON DELETE CASCADE NOT NULL,
  name TEXT NOT NULL,
  description TEXT,
  estimated_minutes INT NOT NULL,
  preferred_time TEXT,
  scheduled_days INT[],
  is_template BOOLEAN NOT NULL DEFAULT FALSE,
  created_at TIMESTAMPTZ NOT NULL DEFAULT NOW()
);

CREATE TABLE IF NOT EXISTS routine_steps (
  id UUID PRIMARY KEY DEFAULT uuid_generate_v4(),
  routine_id UUID REFERENCES routines(id) ON DELETE CASCADE NOT NULL,
  activity_id UUID REFERENCES activities(id),
  name TEXT NOT NULL,
  description TEXT,
  duration_seconds INT NOT NULL,
  sort_order INT NOT NULL,
  category TEXT NOT NULL
);

CREATE TABLE IF NOT EXISTS activity_logs (
  id UUID PRIMARY KEY DEFAULT uuid_generate_v4(),
  user_id UUID REFERENCES profiles(id) ON DELETE CASCADE NOT NULL,
  activity_id UUID REFERENCES activities(id) NOT NULL,
  plant_id UUID REFERENCES plants(id),
  completed_at TIMESTAMPTZ NOT NULL DEFAULT NOW(),
  duration INT,
  count INT,
  note TEXT,
  growth_points_earned INT NOT NULL DEFAULT 0,
  routine_id UUID REFERENCES routines(id)
);

CREATE TABLE IF NOT EXISTS checkins (
  id UUID PRIMARY KEY DEFAULT uuid_generate_v4(),
  user_id UUID REFERENCES profiles(id) ON DELETE CASCADE NOT NULL,
  date DATE NOT NULL,
  mood TEXT NOT NULL,
  energy_level INT NOT NULL CHECK (energy_level BETWEEN 1 AND 10),
  sleep_quality TEXT,
  hours_slept NUMERIC(3,1),
  note TEXT,
  created_at TIMESTAMPTZ NOT NULL DEFAULT NOW(),
  UNIQUE(user_id, date)
);

CREATE TABLE IF NOT EXISTS journal_entries (
  id UUID PRIMARY KEY DEFAULT uuid_generate_v4(),
  user_id UUID REFERENCES profiles(id) ON DELETE CASCADE NOT NULL,
  date DATE NOT NULL,
  content TEXT NOT NULL,
  prompt TEXT,
  photo_urls TEXT[],
  tags TEXT[],
  linked_mood TEXT,
  created_at TIMESTAMPTZ NOT NULL DEFAULT NOW(),
  updated_at TIMESTAMPTZ NOT NULL DEFAULT NOW()
);

-- 3. TRIGGER FOR AUTH SYNC
CREATE OR REPLACE FUNCTION public.handle_new_user()
RETURNS TRIGGER
LANGUAGE plpgsql
SECURITY DEFINER SET search_path = public
AS $$
BEGIN
  INSERT INTO public.profiles (id, display_name, avatar_url, rhythm_type)
  VALUES (
    NEW.id,
    COALESCE(NEW.raw_user_meta_data->>'display_name', split_part(NEW.email, '@', 1)),
    NEW.raw_user_meta_data->>'avatar_url',
    COALESCE(NEW.raw_user_meta_data->>'rhythm_type', 'steadyRiser')
  );
  RETURN NEW;
END;
$$;

DROP TRIGGER IF EXISTS on_auth_user_created ON auth.users;
CREATE TRIGGER on_auth_user_created
AFTER INSERT ON auth.users
FOR EACH ROW
EXECUTE FUNCTION public.handle_new_user();

-- 4. RLS ENABLING
ALTER TABLE profiles ENABLE ROW LEVEL SECURITY;
ALTER TABLE plants ENABLE ROW LEVEL SECURITY;
ALTER TABLE activities ENABLE ROW LEVEL SECURITY;
ALTER TABLE routines ENABLE ROW LEVEL SECURITY;
ALTER TABLE checkins ENABLE ROW LEVEL SECURITY;

-- Basic Policies
DO $$ BEGIN
    CREATE POLICY "Users view own profile" ON profiles FOR SELECT USING (auth.uid() = id);
    CREATE POLICY "Users manage own plants" ON plants FOR ALL USING (auth.uid() = user_id);
    CREATE POLICY "Users view system activities" ON activities FOR SELECT USING (is_system = true OR auth.uid() = user_id);
    CREATE POLICY "Users manage own checkins" ON checkins FOR ALL USING (auth.uid() = user_id);
EXCEPTION WHEN duplicate_object THEN NULL; END $$;

-- 5. DATA SEEDING (REAL USERS)
DO $$
DECLARE
    u_noah UUID := '3bbdb8b5-de34-477d-8332-ae665fe03f64';
    u_liam UUID := '4411f58c-f069-4fc4-9733-cb0e06866ef7';
    u_chloe UUID := '4be0ea83-2eb3-4fc8-938c-a3f494256bc7';
    u_mia UUID := '99456e24-f391-4021-91f1-0a42b8292a56';
    u_zoe UUID := 'e19929c0-eb87-4f94-aee0-4eaa3c50af5a';
    
    act_walk UUID; act_breathe UUID; act_water UUID;
BEGIN
    -- Seed System Activities
    INSERT INTO activities (name, category, activity_type, growth_points, is_system)
    VALUES 
      ('Morning Walk', 'body', 'timed', 15, true),
      ('5-min Breathe', 'mind', 'timed', 10, true),
      ('Drink Water', 'body', 'boolean', 5, true),
      ('Read 10 pages', 'learn', 'boolean', 12, true)
    ON CONFLICT DO NOTHING;

    SELECT id INTO act_walk FROM activities WHERE name = 'Morning Walk' LIMIT 1;
    SELECT id INTO act_breathe FROM activities WHERE name = '5-min Breathe' LIMIT 1;
    SELECT id INTO act_water FROM activities WHERE name = 'Drink Water' LIMIT 1;

    -- Seed Profiles (Ensuring they match real user data)
    INSERT INTO profiles (id, display_name, rhythm_type, gardener_level, total_growth_points)
    VALUES 
      (u_mia, 'Mia Chen', 'steadyRiser', 14, 2450),
      (u_liam, 'Liam', 'nightOwl', 3, 450),
      (u_chloe, 'Chloe', 'earlyBird', 8, 1200),
      (u_noah, 'Noah', 'middayDreamer', 5, 800),
      (u_zoe, 'Zoe', 'steadyRiser', 6, 950)
    ON CONFLICT (id) DO UPDATE SET gardener_level = EXCLUDED.gardener_level;

    -- Seed Plants
    INSERT INTO plants (user_id, category, plant_type, growth_stage, health_score, level)
    VALUES 
      (u_mia, 'body', 'oak', 3, 95.0, 14), (u_mia, 'mind', 'lavender', 2, 88.0, 10),
      (u_liam, 'mind', 'lavender', 0, 45.0, 1),
      (u_chloe, 'learn', 'vine', 3, 98.0, 12),
      (u_noah, 'create', 'sunflower', 2, 90.0, 9),
      (u_zoe, 'body', 'oak', 1, 80.0, 6)
    ON CONFLICT DO NOTHING;

    -- Seed historical Check-ins (7 days)
    FOR i IN 0..6 LOOP
        INSERT INTO checkins (user_id, date, mood, energy_level)
        VALUES (u_mia, CURRENT_DATE - i, 'happy', 8), (u_liam, CURRENT_DATE - i, 'tired', 4)
        ON CONFLICT DO NOTHING;
    END LOOP;
END $$;
