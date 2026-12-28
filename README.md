# Secret for PostgreSQL

Generate URL-safe tokens with PostgreSQL 19, `pgcrypto` and native Base64URL encoding.

```sh
psql -X -v ON_ERROR_STOP=1 -f secret.sql
```

```sql
SELECT secret();   -- 64 characters
SELECT secret(32); -- 32 characters
```

Each row gets a fresh token. Length is 1–1024 **characters**. NULL returns NULL.
The [Node.js version](https://github.com/Parsifal/secret) takes **bytes**.

Test with `psql -X -v ON_ERROR_STOP=1 -f test.sql`.
