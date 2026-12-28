DO $$
DECLARE
    n integer;
    token text;
BEGIN
    SET LOCAL plpgsql.check_asserts = on;
    ASSERT length(secret()) = 64;
    ASSERT secret(NULL) IS NULL;
    ASSERT (SELECT count(DISTINCT secret()) FROM generate_series(1, 100)) = 100;

    FOR n IN 1..1024 LOOP
        token := secret(n);
        ASSERT length(token) = n AND token COLLATE "C" ~ '^[A-Za-z0-9_-]+$', format('Invalid token of length %s', n);
    END LOOP;

    FOREACH n IN ARRAY ARRAY['-2147483648'::integer, -1, 0, 1025, 2147483647] LOOP
        BEGIN
            PERFORM secret(n);
            RAISE EXCEPTION 'Accepted invalid length %', n;
        EXCEPTION WHEN invalid_parameter_value THEN NULL;
        END;
    END LOOP;
END
$$;
