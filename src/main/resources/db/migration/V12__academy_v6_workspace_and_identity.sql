-- Additive: leave existing identity IDs, session hashes, XP, notes and curriculum unchanged.
ALTER TABLE users ADD COLUMN IF NOT EXISTS email_verified boolean NOT NULL DEFAULT true;
ALTER TABLE users ALTER COLUMN email_verified SET DEFAULT false;
CREATE TABLE IF NOT EXISTS academy_workspace_state (
  user_id uuid NOT NULL REFERENCES users(id) ON DELETE CASCADE,
  state_key varchar(60) NOT NULL,
  payload jsonb NOT NULL,
  updated_at timestamptz NOT NULL DEFAULT now(),
  PRIMARY KEY (user_id,state_key)
);
CREATE TABLE IF NOT EXISTS academy_identity (
  provider varchar(20) NOT NULL,
  subject varchar(255) NOT NULL,
  user_id uuid NOT NULL REFERENCES users(id) ON DELETE CASCADE,
  created_at timestamptz NOT NULL DEFAULT now(),
  PRIMARY KEY(provider,subject),
  UNIQUE(user_id,provider)
);
CREATE TABLE IF NOT EXISTS academy_auth_ticket (
  token_hash varchar(64) PRIMARY KEY,
  purpose varchar(30) NOT NULL,
  user_id uuid REFERENCES users(id) ON DELETE CASCADE,
  detail varchar(300),
  expires_at timestamptz NOT NULL
);
CREATE INDEX IF NOT EXISTS academy_auth_ticket_expires ON academy_auth_ticket(expires_at);
