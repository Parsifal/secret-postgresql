do $$
declare
    n integer;
    token text;
begin
    assert length(secret()) = 64;
    assert secret(null) is null;
    assert (select count(distinct secret()) from generate_series(1, 100)) = 100;

    foreach n in array array[1, 2, 3, 63, 64, 76, 77, 1024] loop
        token := secret(n);
        assert length(token) = n and token ~ '^[A-Za-z0-9_-]+$';
    end loop;

    foreach n in array array[-1, 0, 1025] loop
        begin
            perform secret(n);
            raise exception 'Accepted invalid length %', n;
        exception when invalid_parameter_value then
            null;
        end;
    end loop;
end
$$;
