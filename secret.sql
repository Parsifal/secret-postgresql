CREATE EXTENSION IF NOT EXISTS pgcrypto;

CREATE OR REPLACE FUNCTION secret(length integer DEFAULT 64)
    RETURNS text
    LANGUAGE plpgsql
    VOLATILE STRICT
    AS $$
BEGIN
    IF length NOT BETWEEN 1 AND 1024 THEN
        RAISE EXCEPTION 'Expected 1 to 1024 characters'
            USING ERRCODE = '22023';
    END IF;
    -- Each output character needs six random bits, even the last one.
    RETURN left(encode(gen_random_bytes((length * 3 + 3) / 4), 'base64url'), length);
END
$$;
