# Grove Backend (Supabase)

This folder contains the backend configuration and database schema for the Grove wellness garden app.

## 🚀 Setup Instructions

1.  **Create a Supabase Project:**
    - Go to [Supabase](https://supabase.com/) and create a new project.
    - Note your `Project URL` and `Anon Key` from the project settings (API tab).

2.  **Initialize the Database:**
    - Go to the **SQL Editor** in your Supabase dashboard.
    - Click on **New query**.
    - Copy the contents of `supabase/migrations/01_initial_schema.sql` and paste it into the editor.
    - Run the query to create all tables and Row Level Security (RLS) policies.

3.  **Storage Buckets (Optional but Recommended):**
    - Go to **Storage** and create two buckets:
        - `avatars`: Set to Public.
        - `journal_photos`: Set to Private (RLS enabled).
    - Add RLS policies for these buckets to allow users to upload to their own folders.

4.  **Edge Functions (Future):**
    - The `growth_events` and `achievements` systems can be further automated using Supabase Edge Functions.

## 🔑 Environment Variables

To connect your Flutter app to this backend, you will need to set up the following environment variables (usually in a `.env` file in the root of the Flutter project):

```env
SUPABASE_URL=your_project_url_here
SUPABASE_ANON_KEY=your_anon_key_here
```

## 📂 Database Schema Overview

- **`profiles`**: User profiles, including level, streaks, and preferences.
- **`plants`**: The core garden entities, each representing a wellness area.
- **`checkins`**: Daily mood, energy, and sleep check-ins.
- **`activities`**: Library of wellness activities (system-provided and custom).
- **`activity_logs`**: History of completed activities.
- **`routines`**: Structured sequences of activities (e.g., "Morning Bloom").
- **`journal_entries`**: Personal reflections and photo logs.
- **`growth_events`**: Detailed log of XP/Growth points earned.
- **`achievements`**: System-wide milestones.
- **`friendships`**: Social connections between gardeners.

## 🛡️ Security

Row Level Security (RLS) is enabled on all tables. Users can only access and modify their own data. System activities and achievements are readable by all authenticated users.
