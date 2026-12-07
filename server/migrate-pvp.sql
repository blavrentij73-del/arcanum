ALTER TABLE players ADD COLUMN team TEXT NOT NULL DEFAULT '[]';
ALTER TABLE players ADD COLUMN last_seen INTEGER NOT NULL DEFAULT 0;

CREATE INDEX IF NOT EXISTS idx_players_match
  ON players (last_seen DESC, trophies ASC);
