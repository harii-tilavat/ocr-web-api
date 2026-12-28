# Local configuration

Copy .env.example to .env and supply your own database and mail settings. Import db/schema.sql into an empty MySQL database. Use a fresh random signing secret in a private file outside the repository. Set JWT_KEY_PATH to its absolute path and restart the API. Signing and verification use the same file.

Replace any credentials previously stored in Git before starting the API. Revoke old mail, payment and OCR provider credentials at the provider and rotate the database password. Invalidate existing sessions. Do not reuse keys from earlier commits.

Uploads, logs, environment files and database exports stay local. Use synthetic data for development.
