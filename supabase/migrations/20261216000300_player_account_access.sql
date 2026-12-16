-- Remove default access to the player account schema
REVOKE ALL ON SCHEMA player_account
FROM PUBLIC, anon, authenticated;

-- Allow authenticated players to access the schema
GRANT USAGE ON SCHEMA player_account
TO authenticated, service_role;

-- Remove default table permissions
REVOKE ALL ON player_account.user_profile
FROM PUBLIC, anon, authenticated;

-- Allow authenticated players to view profiles
GRANT SELECT ON player_account.user_profile
TO authenticated;

-- Allow players to update specific profile fields
GRANT UPDATE (
    display_name,
    bio,
    profile_image_id
)
ON player_account.user_profile
TO authenticated;

-- Allow trusted backend services to manage profiles
GRANT ALL ON player_account.user_profile
TO service_role;

-- Enable Row Level Security
ALTER TABLE player_account.user_profile
ENABLE ROW LEVEL SECURITY;

-- Allow authenticated players to view profiles
CREATE POLICY player_profile_select
ON player_account.user_profile
FOR SELECT
TO authenticated
USING (true);

-- Allow players to update only their own profile
CREATE POLICY player_profile_update
ON player_account.user_profile
FOR UPDATE
TO authenticated
USING (
    (SELECT auth.uid()) = player_id
)
WITH CHECK (
    (SELECT auth.uid()) = player_id
);