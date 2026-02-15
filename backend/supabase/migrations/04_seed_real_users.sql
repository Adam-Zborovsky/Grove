-- Migration: 04_seed_real_users.sql
-- Description: Seeds the database for the 5 real authenticated users

DO $$
DECLARE
    -- IDs from your Auth logs
    user_mia_id UUID := '99456e24-f391-4021-91f1-0a42b8292a56';
    user_liam_id UUID := '4411f58c-f069-4fc4-9733-cb0e06866ef7';
    user_chloe_id UUID := '4be0ea83-2eb3-4fc8-938c-a3f494256bc7';
    user_noah_id UUID := '3bbdb8b5-de34-477d-8332-ae665fe03f64';
    user_zoe_id UUID := 'e19929c0-eb87-4f94-aee0-4eaa3c50af5a';
    
    -- Activity IDs
    act_walk_id UUID;
    act_breathe_id UUID;
    act_pages_id UUID;
    act_water_id UUID;
    act_stretch_id UUID;
    
    -- Routine ID
    routine_morning_mia UUID;
BEGIN
    -- 1. Ensure Profiles Exist (Manual check in case trigger missed manual creation)
    INSERT INTO public.profiles (id, display_name, rhythm_type, gardener_level, total_growth_points)
    VALUES 
      (user_mia_id, 'Mia Chen', 'steadyRiser', 14, 2450),
      (user_liam_id, 'Liam', 'nightOwl', 3, 450),
      (user_chloe_id, 'Chloe', 'earlyBird', 8, 1200),
      (user_noah_id, 'Noah', 'middayDreamer', 5, 800),
      (user_zoe_id, 'Zoe', 'steadyRiser', 6, 950)
    ON CONFLICT (id) DO UPDATE SET
      display_name = EXCLUDED.display_name,
      gardener_level = EXCLUDED.gardener_level,
      total_growth_points = EXCLUDED.total_growth_points;

    -- 2. Fetch System Activity IDs
    SELECT id INTO act_walk_id FROM activities WHERE name = 'Morning Walk' LIMIT 1;
    SELECT id INTO act_breathe_id FROM activities WHERE name = '5-min Breathe' LIMIT 1;
    SELECT id INTO act_pages_id FROM activities WHERE name = 'Read 10 pages' LIMIT 1;
    SELECT id INTO act_water_id FROM activities WHERE name = 'Drink Water' LIMIT 1;
    SELECT id INTO act_stretch_id FROM activities WHERE name = 'Stretching' LIMIT 1;

    -- 3. Seed Plants (Diversity across users)
    INSERT INTO plants (user_id, category, plant_type, growth_stage, health_score, current_streak, level)
    VALUES 
      -- Mia's vibrant garden
      (user_mia_id, 'body', 'oak', 3, 95.0, 12, 14),
      (user_mia_id, 'mind', 'lavender', 2, 88.0, 5, 10),
      (user_mia_id, 'rest', 'moonflower', 1, 70.0, 3, 5),
      (user_mia_id, 'learn', 'vine', 2, 92.0, 12, 12),
      (user_mia_id, 'connect', 'rose', 1, 85.0, 4, 8),
      -- Liam's starting garden
      (user_liam_id, 'mind', 'lavender', 0, 45.0, 0, 1),
      (user_liam_id, 'rest', 'moonflower', 1, 60.0, 2, 3),
      -- Chloe's growth focus
      (user_chloe_id, 'learn', 'vine', 3, 98.0, 15, 12),
      (user_chloe_id, 'body', 'oak', 2, 82.0, 10, 8),
      -- Noah's active garden
      (user_noah_id, 'create', 'sunflower', 2, 90.0, 7, 9),
      (user_noah_id, 'connect', 'rose', 1, 75.0, 3, 4),
      -- Zoe's steady growth
      (user_zoe_id, 'body', 'oak', 1, 80.0, 5, 6),
      (user_zoe_id, 'mind', 'lavender', 1, 82.0, 5, 6)
    ON CONFLICT DO NOTHING;

    -- 4. Seed Check-ins (Historical data for patterns)
    FOR i IN 0..6 LOOP
        INSERT INTO checkins (user_id, date, mood, energy_level, sleep_quality, hours_slept)
        VALUES 
          (user_mia_id, CURRENT_DATE - i, 'happy', 8, 'good', 7.5),
          (user_liam_id, CURRENT_DATE - i, 'tired', 4, 'fair', 6.0),
          (user_chloe_id, CURRENT_DATE - i, 'focused', 9, 'excellent', 8.0),
          (user_noah_id, CURRENT_DATE - i, 'radiant', 10, 'good', 7.0),
          (user_zoe_id, CURRENT_DATE - i, 'calm', 7, 'good', 7.2)
        ON CONFLICT (user_id, date) DO NOTHING;
    END LOOP;

    -- 5. Seed Mia's Morning Routine
    INSERT INTO routines (user_id, name, description, estimated_minutes, preferred_time, scheduled_days)
    VALUES (user_mia_id, 'Morning Bloom', 'Wake up your body and mind', 25, 'morning', '{1,2,3,4,5}')
    RETURNING id INTO routine_morning_mia;

    INSERT INTO routine_steps (routine_id, activity_id, name, duration_seconds, sort_order, category)
    VALUES 
      (routine_morning_mia, act_walk_id, 'Morning Walk', 1200, 1, 'body'),
      (routine_morning_mia, act_breathe_id, 'Focus Breath', 300, 2, 'mind')
    ON CONFLICT DO NOTHING;

    -- 6. Seed Activity Logs (Simulate "Today's Care" completion)
    INSERT INTO activity_logs (user_id, activity_id, completed_at, growth_points_earned)
    VALUES 
      (user_mia_id, act_walk_id, now() - interval '2 hours', 15),
      (user_chloe_id, act_pages_id, now() - interval '1 hour', 12),
      (user_zoe_id, act_water_id, now() - interval '30 minutes', 5)
    ON CONFLICT DO NOTHING;

END $$;
