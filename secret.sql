create extension if not exists pgcrypto;

create or replace function secret(length integer default 64)
returns text
language plpgsql volatile strict
as $$
begin
    if length not between 1 and 1024 then
        raise exception 'Expected 1 to 1024 characters' using errcode = '22023';
    end if;

    -- Each output character needs six random bits, even the last one.
    return left(encode(gen_random_bytes((length * 3 + 3) / 4), 'base64url'), length);
end
$$;
