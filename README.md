# Secret for PostgreSQL

Generate URL-safe tokens with PostgreSQL 19, `pgcrypto` and native Base64URL encoding.

Install and test in one transaction. A failed check rolls back the installation.

```sh
psql -X -1 -v ON_ERROR_STOP=1 -f secret.sql -f test.sql
```

```sql
SELECT secret();   -- 64 characters
SELECT secret(32); -- 32 characters
```

Each row gets a fresh token. Length is 1–1024 **characters**. NULL returns NULL.
Lengths outside that range raise `invalid_parameter_value` (SQLSTATE `22023`).

Store the token as text. The function trims the encoding to the requested width, so arbitrary
lengths may not round-trip through a Base64URL decoder. For a 32-character field, use `secret(32)`
here and `secret(24)` in the [Node.js version](https://github.com/Parsifal/secret), which takes bytes.

Test with `psql -X -v ON_ERROR_STOP=1 -f test.sql`.
