# secret-postgresql

Generate URL-safe random strings in PostgreSQL using `pgcrypto`.

```sh
psql -v ON_ERROR_STOP=1 -f secret.sql
```

```sql
select secret();    -- 64 characters
select secret(32);  -- 32 characters
```

The argument counts characters from 1 to 1024. The alphabet is
`A–Z`, `a–z`, `0–9`, `-` and `_`. A null argument returns null.
The function is volatile so each row gets a fresh value.

Run `psql -v ON_ERROR_STOP=1 -f test.sql` after installation.
