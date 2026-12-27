# Secret for PostgreSQL

Generate a URL-safe token of a given length in PostgreSQL 19 with
`pgcrypto` and native Base64URL encoding.

```sh
psql -X -v ON_ERROR_STOP=1 -f secret.sql
```

```sql
select secret();    -- 64 characters
select secret(32);  -- 32 characters
```

The argument counts **characters** from 1 to 1024. A null input returns
null. Each row gets a fresh value. For a length in **bytes** in Node.js,
see [secret](https://github.com/Parsifal/secret).

Run `psql -X -v ON_ERROR_STOP=1 -f test.sql` after installation.
