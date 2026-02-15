-- Migration: 02_auth_trigger.sql
-- Description: Sets up the automatic profile creation trigger and system activities

-- 1. Ensure profiles is linked to auth.users
ALTER TABLE public.profiles 
ADD CONSTRAINT profiles_id_fkey 
FOREIGN KEY (id) REFERENCES auth.users(id) ON DELETE CASCADE;

-- 2. Create the function to handle new user profiles
CREATE OR REPLACE FUNCTION public.handle_new_user()
RETURNS TRIGGER
LANGUAGE plpgsql
SECURITY DEFINER 
SET search_path = public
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

-- 2. Create the trigger
DROP TRIGGER IF EXISTS on_auth_user_created ON auth.users;
CREATE TRIGGER on_auth_user_created
AFTER INSERT ON auth.users
FOR EACH ROW
EXECUTE FUNCTION public.handle_new_user();

-- 3. Seed System Activities
INSERT INTO public.activities (name, category, activity_type, default_duration, growth_points, is_system)
VALUES 
  ('Morning Walk', 'body', 'timed', 1200, 15, true),
  ('5-min Breathe', 'mind', 'timed', 300, 10, true),
  ('Read 10 pages', 'learn', 'boolean', NULL, 12, true),
  ('Drink Water', 'body', 'boolean', NULL, 5, true),
  ('Call a Friend', 'connect', 'boolean', NULL, 20, true),
  ('Stretching', 'body', 'timed', 600, 10, true),
  ('Evening Reflection', 'mind', 'journaled', NULL, 15, true),
  ('Doodle Session', 'create', 'timed', 900, 12, true),
  ('Early Bedtime', 'rest', 'boolean', NULL, 25, true)
ON CONFLICT DO NOTHING;
