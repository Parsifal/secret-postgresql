CREATE EXTENSION IF NOT EXISTS pgcrypto;

CREATE OR REPLACE FUNCTION secret(length integer DEFAULT 64)
RETURNS text LANGUAGE plpgsql VOLATILE STRICT AS $$
BEGIN
    IF length NOT BETWEEN 1 AND 1024 THEN
        RAISE invalid_parameter_value USING MESSAGE = 'Expected 1 to 1024 characters';
    END IF;

    -- Round up to whole bytes for six random bits per character.
    RETURN left(encode(gen_random_bytes((length * 3 + 3) / 4), 'base64url'), length);
END
$$;
