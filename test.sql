DO $$
DECLARE
    n integer;
    token text;
BEGIN
    PERFORM set_config('plpgsql.check_asserts', 'on', true);
    ASSERT length(secret()) = 64;
    ASSERT secret(NULL) IS NULL;
    ASSERT (SELECT count(DISTINCT secret()) FROM generate_series(1, 100)) = 100;

    FOR n IN 1..1024 LOOP
        token := secret(n);
        ASSERT length(token) = n AND token ~ '^[A-Za-z0-9_-]+$', format('Invalid token of length %s', n);
    END LOOP;

    FOREACH n IN ARRAY ARRAY[-1, 0, 1025] LOOP
        BEGIN
            PERFORM secret(n);
            RAISE EXCEPTION 'Accepted invalid length %', n;
        EXCEPTION WHEN invalid_parameter_value THEN NULL;
        END;
    END LOOP;
END
$$;
