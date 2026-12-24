-- A small start. Times are UTC, in ISO 8601.
PRAGMA journal_mode = WAL;
PRAGMA foreign_keys = ON;

CREATE TABLE accounts (
  id      TEXT PRIMARY KEY,
  handle  TEXT NOT NULL,
  paused  INTEGER NOT NULL DEFAULT 1          -- a new account starts paused
);

CREATE TABLE ideas (
  id       INTEGER PRIMARY KEY,
  account  TEXT NOT NULL REFERENCES accounts(id),
  text     TEXT NOT NULL,
  state    TEXT NOT NULL DEFAULT 'trying' CHECK (state IN ('trying', 'winner', 'dropped')),
  source   TEXT,                              -- where it came from
  created  TEXT NOT NULL
);

CREATE TABLE posts (
  id           INTEGER PRIMARY KEY,
  account      TEXT NOT NULL REFERENCES accounts(id),
  idea         INTEGER REFERENCES ideas(id),
  format       TEXT NOT NULL,
  caption      TEXT NOT NULL,
  file         TEXT NOT NULL,
  ai_made      INTEGER NOT NULL DEFAULT 1,
  score        REAL,
  state        TEXT NOT NULL DEFAULT 'draft'
               CHECK (state IN ('draft', 'ready', 'sending', 'uncertain', 'published', 'rejected')),
  only_on      TEXT,                          -- set when the post depends on a date
  scheduled    TEXT,
  published    TEXT,
  platform_id  TEXT UNIQUE                    -- the same post can't be noted twice
);

CREATE TABLE numbers (
  post       INTEGER NOT NULL REFERENCES posts(id),
  read_at    TEXT NOT NULL,
  age_hours  REAL NOT NULL,                   -- compare posts at the same age
  views      INTEGER,
  reach      INTEGER,
  likes      INTEGER,
  comments   INTEGER,
  shares     INTEGER,
  saves      INTEGER,
  PRIMARY KEY (post, read_at)
);

CREATE TABLE decisions (                      -- what an agent changed, and why
  id       INTEGER PRIMARY KEY,
  account  TEXT REFERENCES accounts(id),
  what     TEXT NOT NULL,
  before   TEXT,
  after    TEXT,
  why      TEXT NOT NULL,
  made     TEXT NOT NULL,
  undone   TEXT
);

-- Shares and saves per 1,000 people reached, about two days after publishing.
CREATE VIEW early_signal AS
SELECT p.id AS post, p.account, p.idea, p.format,
       1000.0 * (n.shares + n.saves) / n.reach AS shares_saves_per_1000
FROM posts p
JOIN numbers n ON n.post = p.id
WHERE n.reach > 0
  AND n.read_at = (SELECT MIN(read_at) FROM numbers WHERE post = p.id AND age_hours >= 48);
