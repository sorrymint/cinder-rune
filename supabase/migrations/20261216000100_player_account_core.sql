-- Create a separate schema for player accounts
CREATE SCHEMA IF NOT EXISTS player_account;

-- Create the player profile table
CREATE TABLE player_account.user_profile (
    player_id UUID PRIMARY KEY
        REFERENCES auth.users(id)
        ON DELETE CASCADE,

    player_username VARCHAR(50) NOT NULL UNIQUE,
    display_name VARCHAR(50) NOT NULL,
    bio VARCHAR(250),
    profile_image_id INTEGER,
    ranking VARCHAR(50) NOT NULL DEFAULT 'Unranked',

    created_at TIMESTAMPTZ NOT NULL DEFAULT NOW(),
    updated_at TIMESTAMPTZ NOT NULL DEFAULT NOW(),

    CONSTRAINT valid_username CHECK (
        player_username ~ '^[a-z0-9_]{3,50}$'
    )
);

-- Automatically update the updated_at field
CREATE OR REPLACE FUNCTION player_account.update_timestamp()
RETURNS TRIGGER
LANGUAGE plpgsql
SET search_path = ''
AS $$
BEGIN
    NEW.updated_at = NOW();
    RETURN NEW;
END;
$$;

CREATE TRIGGER update_user_profile_timestamp
BEFORE UPDATE ON player_account.user_profile
FOR EACH ROW
EXECUTE FUNCTION player_account.update_timestamp();