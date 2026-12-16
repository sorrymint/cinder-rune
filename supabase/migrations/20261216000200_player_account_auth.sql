-- Automatically create a profile when a player registers
CREATE OR REPLACE FUNCTION player_account.create_user_profile()
RETURNS TRIGGER
LANGUAGE plpgsql
SECURITY DEFINER
SET search_path = ''
AS $$
BEGIN
    INSERT INTO player_account.user_profile (
        player_id,
        player_username,
        display_name
    )
    VALUES (
        NEW.id,
        LOWER(TRIM(
            NEW.raw_user_meta_data ->> 'username'
        )),
        TRIM(
            NEW.raw_user_meta_data ->> 'username'
        )
    );

    RETURN NEW;
END;
$$;

-- Run the function whenever an account is created
CREATE TRIGGER on_player_account_created
AFTER INSERT ON auth.users
FOR EACH ROW
EXECUTE FUNCTION player_account.create_user_profile();

-- Prevent direct execution by application users
REVOKE EXECUTE
ON FUNCTION player_account.create_user_profile()
FROM PUBLIC, anon, authenticated;