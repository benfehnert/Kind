-- The app reaches personal data only through the API, which connects with the
-- service role or directly to Postgres. The anon and authenticated roles never
-- need table access, yet several policies let any signed-in user read every
-- row (emails, activity posts with logged health details, messages).
--
-- To undo: GRANT SELECT, INSERT, UPDATE, DELETE ON <table> TO anon, authenticated;

-- Live projects already have this on; migrations did not say so.
ALTER TABLE public.user_exploration_updates ENABLE ROW LEVEL SECURITY;

REVOKE ALL ON
  public.individuals,
  public.privacy_settings,
  public.user_explorations,
  public.daily_logs,
  public.individual_badges,
  public.individual_onboarding,
  public.individual_consents,
  public.exploration_consents,
  public.user_exploration_reports,
  public.user_exploration_updates,
  public.activity_posts,
  public.activity_nices,
  public.activity_messages,
  public.activity_message_reactions,
  public.individual_follows,
  public.researcher_follows,
  public.researcher_exploration_nices,
  public.feed_items,
  public.exploration_participants,
  public.activity_nice_counts,
  public.researcher_exploration_nice_counts
FROM anon, authenticated;

-- New tables start closed; grant access deliberately if one ever needs it.
ALTER DEFAULT PRIVILEGES IN SCHEMA public REVOKE ALL ON TABLES FROM anon, authenticated;
