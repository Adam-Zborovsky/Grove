-- Initial Schema for Grove Wellness App

-- Enable UUID extension
CREATE EXTENSION IF NOT EXISTS "uuid-ossp";

-- Users (extends Supabase auth.users)
CREATE TABLE profiles (
  id UUID PRIMARY KEY,
  display_name TEXT NOT NULL,
  avatar_url TEXT,
  rhythm_type TEXT NOT NULL DEFAULT 'steadyRiser',
  gardener_level INT NOT NULL DEFAULT 1,
  total_growth_points INT NOT NULL DEFAULT 0,
  timezone TEXT NOT NULL DEFAULT 'UTC',
  created_at TIMESTAMPTZ NOT NULL DEFAULT NOW(),
  updated_at TIMESTAMPTZ NOT NULL DEFAULT NOW()
);

-- Plants
CREATE TABLE plants (
  id UUID PRIMARY KEY DEFAULT uuid_generate_v4(),
  user_id UUID REFERENCES profiles(id) ON DELETE CASCADE NOT NULL,
  category TEXT NOT NULL,          -- body, mind, learn, connect, create, rest
  plant_type TEXT NOT NULL,        -- oak, lavender, vine, rose, sunflower, moonflower
  growth_stage INT NOT NULL DEFAULT 0,
  health_score NUMERIC(5,2) NOT NULL DEFAULT 50.00,
  current_streak INT NOT NULL DEFAULT 0,
  longest_streak INT NOT NULL DEFAULT 0,
  total_activities INT NOT NULL DEFAULT 0,
  level INT NOT NULL DEFAULT 1,
  last_watered TIMESTAMPTZ,
  created_at TIMESTAMPTZ NOT NULL DEFAULT NOW()
);

-- Check-ins
CREATE TABLE checkins (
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

-- Activities (library)
CREATE TABLE activities (
  id UUID PRIMARY KEY DEFAULT uuid_generate_v4(),
  user_id UUID REFERENCES profiles(id) ON DELETE CASCADE,  -- NULL for system defaults
  name TEXT NOT NULL,
  category TEXT NOT NULL,
  activity_type TEXT NOT NULL,     -- timed, counted, boolean, journaled
  default_duration INT,            -- seconds
  default_target INT,
  growth_points INT NOT NULL DEFAULT 10,
  is_system BOOLEAN NOT NULL DEFAULT FALSE,
  created_at TIMESTAMPTZ NOT NULL DEFAULT NOW()
);

-- Routines
CREATE TABLE routines (
  id UUID PRIMARY KEY DEFAULT uuid_generate_v4(),
  user_id UUID REFERENCES profiles(id) ON DELETE CASCADE NOT NULL,
  name TEXT NOT NULL,
  description TEXT,
  estimated_minutes INT NOT NULL,
  preferred_time TEXT,             -- morning, afternoon, evening
  scheduled_days INT[],            -- {1,2,3,4,5} for weekdays
  is_template BOOLEAN NOT NULL DEFAULT FALSE,
  created_at TIMESTAMPTZ NOT NULL DEFAULT NOW()
);

-- Activity Logs
CREATE TABLE activity_logs (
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

-- Routine Steps
CREATE TABLE routine_steps (
  id UUID PRIMARY KEY DEFAULT uuid_generate_v4(),
  routine_id UUID REFERENCES routines(id) ON DELETE CASCADE NOT NULL,
  activity_id UUID REFERENCES activities(id),
  name TEXT NOT NULL,
  description TEXT,
  duration_seconds INT NOT NULL,
  sort_order INT NOT NULL,
  category TEXT NOT NULL
);

-- Journal Entries
CREATE TABLE journal_entries (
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

-- Growth Events
CREATE TABLE growth_events (
  id UUID PRIMARY KEY DEFAULT uuid_generate_v4(),
  user_id UUID REFERENCES profiles(id) ON DELETE CASCADE NOT NULL,
  plant_id UUID REFERENCES plants(id) NOT NULL,
  event_type TEXT NOT NULL,
  points_earned INT NOT NULL,
  created_at TIMESTAMPTZ NOT NULL DEFAULT NOW()
);

-- Achievements
CREATE TABLE user_achievements (
  id UUID PRIMARY KEY DEFAULT uuid_generate_v4(),
  user_id UUID REFERENCES profiles(id) ON DELETE CASCADE NOT NULL,
  achievement_key TEXT NOT NULL,
  unlocked_at TIMESTAMPTZ NOT NULL DEFAULT NOW(),
  UNIQUE(user_id, achievement_key)
);

-- Row Level Security (RLS)
ALTER TABLE profiles ENABLE ROW LEVEL SECURITY;
ALTER TABLE plants ENABLE ROW LEVEL SECURITY;
ALTER TABLE checkins ENABLE ROW LEVEL SECURITY;
ALTER TABLE activities ENABLE ROW LEVEL SECURITY;
ALTER TABLE routines ENABLE ROW LEVEL SECURITY;
ALTER TABLE activity_logs ENABLE ROW LEVEL SECURITY;
ALTER TABLE routine_steps ENABLE ROW LEVEL SECURITY;
ALTER TABLE journal_entries ENABLE ROW LEVEL SECURITY;
ALTER TABLE growth_events ENABLE ROW LEVEL SECURITY;
ALTER TABLE user_achievements ENABLE ROW LEVEL SECURITY;

-- Basic Policies (Users can only see their own data)
CREATE POLICY "Users can view own profile" ON profiles FOR SELECT USING (auth.uid() = id);
CREATE POLICY "Users can update own profile" ON profiles FOR UPDATE USING (auth.uid() = id);

CREATE POLICY "Users can manage own plants" ON plants FOR ALL USING (auth.uid() = user_id);
CREATE POLICY "Users can manage own checkins" ON checkins FOR ALL USING (auth.uid() = user_id);
CREATE POLICY "Users can view system activities" ON activities FOR SELECT USING (is_system = true OR auth.uid() = user_id);
CREATE POLICY "Users can manage own activities" ON activities FOR ALL USING (auth.uid() = user_id);
CREATE POLICY "Users can manage own routines" ON routines FOR ALL USING (auth.uid() = user_id);
CREATE POLICY "Users can manage own activity logs" ON activity_logs FOR ALL USING (auth.uid() = user_id);
CREATE POLICY "Users can manage own routine steps" ON routine_steps FOR ALL USING (EXISTS (SELECT 1 FROM routines WHERE id = routine_steps.routine_id AND user_id = auth.uid()));
CREATE POLICY "Users can manage own journal entries" ON journal_entries FOR ALL USING (auth.uid() = user_id);
CREATE POLICY "Users can manage own growth events" ON growth_events FOR ALL USING (auth.uid() = user_id);
CREATE POLICY "Users can manage own achievements" ON user_achievements FOR ALL USING (auth.uid() = user_id);
