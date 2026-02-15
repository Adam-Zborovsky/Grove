-- Migration: 03_seed_mock_data.sql
-- Description: Seeds the database with 5 interconnected users and their wellness data

DO $$
DECLARE
    -- Define UUIDs for our 5 users
    user_mia_id UUID := '00000000-0000-0000-0000-000000000001';
    user_liam_id UUID := '00000000-0000-0000-0000-000000000002';
    user_chloe_id UUID := '00000000-0000-0000-0000-000000000003';
    user_noah_id UUID := '00000000-0000-0000-0000-000000000004';
    user_zoe_id UUID := '00000000-0000-0000-0000-000000000005';
    
    -- Activity IDs
    act_walk_id UUID;
    act_breathe_id UUID;
    act_pages_id UUID;
    act_water_id UUID;
    
    -- Routine IDs
    routine_morning_mia UUID;
    routine_evening_mia UUID;
BEGIN
    -- 1. Create Auth Users (Bypassing hashing for local simulation convenience)
    -- Note: This works in local Supabase SQL editor. 
    -- Password is 'password123'
    INSERT INTO auth.users (id, email, encrypted_password, email_confirmed_at, raw_user_meta_data, aud, role)
    VALUES 
      (user_mia_id, 'mia@example.com', '$2a$10$7EqJtq98hPzEX7fNZaFWueuHuy9W4nUQL9WzjnUMfyEshrvLbfSma', now(), '{"display_name": "Mia", "rhythm_type": "steadyRiser"}', 'authenticated', 'authenticated'),
      (user_liam_id, 'liam@example.com', '$2a$10$7EqJtq98hPzEX7fNZaFWueuHuy9W4nUQL9WzjnUMfyEshrvLbfSma', now(), '{"display_name": "Liam", "rhythm_type": "nightOwl"}', 'authenticated', 'authenticated'),
      (user_chloe_id, 'chloe@example.com', '$2a$10$7EqJtq98hPzEX7fNZaFWueuHuy9W4nUQL9WzjnUMfyEshrvLbfSma', now(), '{"display_name": "Chloe", "rhythm_type": "middayDreamer"}', 'authenticated', 'authenticated'),
      (user_noah_id, 'noah@example.com', '$2a$10$7EqJtq98hPzEX7fNZaFWueuHuy9W4nUQL9WzjnUMfyEshrvLbfSma', now(), '{"display_name": "Noah", "rhythm_type": "earlyBird"}', 'authenticated', 'authenticated'),
      (user_zoe_id, 'zoe@example.com', '$2a$10$7EqJtq98hPzEX7fNZaFWueuHuy9W4nUQL9WzjnUMfyEshrvLbfSma', now(), '{"display_name": "Zoe", "rhythm_type": "steadyRiser"}', 'authenticated', 'authenticated')
    ON CONFLICT (id) DO NOTHING;

    -- 2. Profiles are handled by trigger from 02 migration.
    -- Updating some extra fields for diversity
    UPDATE profiles SET gardener_level = 5, total_growth_points = 1250 WHERE id = user_mia_id;
    UPDATE profiles SET gardener_level = 3, total_growth_points = 450 WHERE id = user_liam_id;

    -- 3. Get System Activity IDs
    SELECT id INTO act_walk_id FROM activities WHERE name = 'Morning Walk' LIMIT 1;
    SELECT id INTO act_breathe_id FROM activities WHERE name = '5-min Breathe' LIMIT 1;
    SELECT id INTO act_pages_id FROM activities WHERE name = 'Read 10 pages' LIMIT 1;
    SELECT id INTO act_water_id FROM activities WHERE name = 'Drink Water' LIMIT 1;

    -- 4. Seed Plants
    INSERT INTO plants (user_id, category, plant_type, growth_stage, health_score, current_streak, level)
    VALUES 
      (user_mia_id, 'body', 'oak', 2, 85.0, 5, 3),
      (user_mia_id, 'mind', 'lavender', 1, 92.0, 3, 2),
      (user_liam_id, 'body', 'oak', 0, 45.0, 0, 1),
      (user_chloe_id, 'learn', 'vine', 3, 78.0, 12, 4),
      (user_noah_id, 'body', 'sunflower', 2, 88.0, 7, 3),
      (user_zoe_id, 'connect', 'rose', 1, 65.0, 2, 2);

    -- 5. Seed Check-ins (Last 3 days for everyone)
    FOR i IN 0..2 LOOP
        INSERT INTO checkins (user_id, date, mood, energy_level, sleep_quality, hours_slept)
        VALUES 
          (user_mia_id, CURRENT_DATE - i, 'happy', 8, 'good', 7.5),
          (user_liam_id, CURRENT_DATE - i, 'tired', 4, 'poor', 5.0),
          (user_chloe_id, CURRENT_DATE - i, 'calm', 7, 'excellent', 8.0),
          (user_noah_id, CURRENT_DATE - i, 'energetic', 9, 'good', 7.0),
          (user_zoe_id, CURRENT_DATE - i, 'neutral', 6, 'fair', 6.5)
        ON CONFLICT DO NOTHING;
    END LOOP;

    -- 6. Seed Routines for Mia
    INSERT INTO routines (id, user_id, name, description, estimated_minutes, preferred_time, scheduled_days)
    VALUES (gen_random_uuid(), user_mia_id, 'Morning Vitality', 'Start the day with movement', 30, 'morning', '{1,2,3,4,5}')
    RETURNING id INTO routine_morning_mia;

    INSERT INTO routine_steps (routine_id, activity_id, name, duration_seconds, sort_order, category)
    VALUES 
      (routine_morning_mia, act_walk_id, 'Brisk Walk', 1200, 1, 'body'),
      (routine_morning_mia, act_water_id, 'Hydrate', 60, 2, 'body');

    -- 7. Seed Activity Logs
    INSERT INTO activity_logs (user_id, activity_id, duration, growth_points_earned, completed_at)
    VALUES 
      (user_mia_id, act_walk_id, 1200, 15, now() - interval '1 hour'),
      (user_mia_id, act_breathe_id, 300, 10, now() - interval '2 hours'),
      (user_liam_id, act_water_id, NULL, 5, now() - interval '30 minutes'),
      (user_chloe_id, act_pages_id, NULL, 12, now() - interval '1 day');

    -- 8. Seed Journal Entries
    INSERT INTO journal_entries (user_id, date, content, linked_mood)
    VALUES 
      (user_mia_id, CURRENT_DATE, 'Woke up early and felt the fresh air. My oak tree is looking great!', 'happy'),
      (user_liam_id, CURRENT_DATE, 'Struggling to get started today, but I drank some water.', 'tired'),
      (user_chloe_id, CURRENT_DATE, 'Finished my chapter. The learning vine is spreading fast.', 'calm');

END $$;
