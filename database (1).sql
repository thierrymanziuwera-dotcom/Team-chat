-- Chart Dashboard database (SQLite)
PRAGMA foreign_keys = ON;

CREATE TABLE users (
  id            INTEGER PRIMARY KEY,
  name          TEXT NOT NULL,
  email         TEXT NOT NULL UNIQUE COLLATE NOCASE,
  password_hash TEXT NOT NULL,  -- never store the real password
  created_at    TEXT NOT NULL DEFAULT (strftime('%Y-%m-%dT%H:%M:%SZ','now'))
);

CREATE TABLE encrypted_datasets (
  id             INTEGER PRIMARY KEY,
  user_id        INTEGER NOT NULL REFERENCES users(id) ON DELETE CASCADE,
  encrypted_name TEXT NOT NULL,
  encrypted_data BLOB NOT NULL,
  created_at     TEXT NOT NULL DEFAULT (strftime('%Y-%m-%dT%H:%M:%SZ','now'))
);

CREATE TABLE charts (
  id         INTEGER PRIMARY KEY,
  user_id    INTEGER NOT NULL REFERENCES users(id) ON DELETE CASCADE,
  dataset_id INTEGER REFERENCES encrypted_datasets(id) ON DELETE SET NULL,
  title      TEXT NOT NULL,
  chart_type TEXT NOT NULL DEFAULT 'bar' CHECK (chart_type IN ('bar','line','pie')),
  settings   TEXT NOT NULL DEFAULT '{}',
  created_at TEXT NOT NULL DEFAULT (strftime('%Y-%m-%dT%H:%M:%SZ','now'))
);

CREATE INDEX datasets_by_user ON encrypted_datasets(user_id, created_at);
CREATE INDEX charts_by_user ON charts(user_id);
