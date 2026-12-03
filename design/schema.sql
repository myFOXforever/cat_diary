-- Cat Diary SQLite schema v2
PRAGMA foreign_keys = ON;

CREATE TABLE cats (
  id INTEGER PRIMARY KEY AUTOINCREMENT,
  name TEXT NOT NULL,
  avatar_path TEXT,
  birthday TEXT,
  gender TEXT,
  breed TEXT,
  neutered INTEGER,
  memo TEXT,
  created_at INTEGER NOT NULL,
  updated_at INTEGER NOT NULL,
  is_archived INTEGER NOT NULL DEFAULT 0
);

CREATE TABLE food_catalog (
  id INTEGER PRIMARY KEY AUTOINCREMENT,
  cat_id INTEGER NOT NULL,
  food_type TEXT NOT NULL CHECK(food_type IN ('DRY_FOOD','TREAT','CAN','POUCH','FREEZE_DRIED','OTHER')),
  brand TEXT,
  name TEXT NOT NULL,
  flavor TEXT,
  package_size_g REAL,
  memo TEXT,
  created_at INTEGER NOT NULL,
  FOREIGN KEY(cat_id) REFERENCES cats(id) ON DELETE CASCADE
);

CREATE TABLE feeding_records (
  id INTEGER PRIMARY KEY AUTOINCREMENT,
  cat_id INTEGER NOT NULL,
  food_id INTEGER,
  food_type TEXT NOT NULL,
  brand_snapshot TEXT,
  food_name_snapshot TEXT,
  offered_g REAL,
  leftover_g REAL,
  consumed_g REAL,
  consumed_known INTEGER NOT NULL DEFAULT 0,
  recorded_at INTEGER NOT NULL,
  note TEXT,
  created_at INTEGER NOT NULL,
  updated_at INTEGER NOT NULL,
  CHECK(offered_g IS NULL OR offered_g >= 0),
  CHECK(leftover_g IS NULL OR leftover_g >= 0),
  CHECK(consumed_g IS NULL OR consumed_g >= 0),
  FOREIGN KEY(cat_id) REFERENCES cats(id) ON DELETE CASCADE,
  FOREIGN KEY(food_id) REFERENCES food_catalog(id) ON DELETE SET NULL
);

CREATE TABLE water_records (
  id INTEGER PRIMARY KEY AUTOINCREMENT,
  cat_id INTEGER NOT NULL,
  amount_ml REAL,
  source TEXT NOT NULL DEFAULT 'DIRECT', -- DIRECT / WET_FOOD / OTHER
  measured INTEGER NOT NULL DEFAULT 1,
  recorded_at INTEGER NOT NULL,
  note TEXT,
  created_at INTEGER NOT NULL,
  FOREIGN KEY(cat_id) REFERENCES cats(id) ON DELETE CASCADE,
  CHECK(amount_ml IS NULL OR amount_ml >= 0)
);

CREATE TABLE litter_records (
  id INTEGER PRIMARY KEY AUTOINCREMENT,
  cat_id INTEGER NOT NULL,
  litter_type TEXT NOT NULL CHECK(litter_type IN ('URINE','STOOL')),
  amount_level TEXT, -- SMALL / NORMAL / LARGE / UNKNOWN
  color TEXT,
  consistency TEXT, -- FORMED / HARD / SOFT / PASTE / WATERY / UNKNOWN
  abnormal_flags_json TEXT,
  recorded_at INTEGER NOT NULL,
  note TEXT,
  created_at INTEGER NOT NULL,
  FOREIGN KEY(cat_id) REFERENCES cats(id) ON DELETE CASCADE
);

CREATE TABLE weight_records (
  id INTEGER PRIMARY KEY AUTOINCREMENT,
  cat_id INTEGER NOT NULL,
  weight_kg REAL NOT NULL CHECK(weight_kg > 0),
  recorded_at INTEGER NOT NULL,
  note TEXT,
  created_at INTEGER NOT NULL,
  FOREIGN KEY(cat_id) REFERENCES cats(id) ON DELETE CASCADE
);

CREATE TABLE medications (
  id INTEGER PRIMARY KEY AUTOINCREMENT,
  cat_id INTEGER NOT NULL,
  name TEXT NOT NULL,
  strength TEXT,
  default_dose TEXT,
  route TEXT,
  instructions TEXT,
  prescribing_vet TEXT,
  created_at INTEGER NOT NULL,
  FOREIGN KEY(cat_id) REFERENCES cats(id) ON DELETE CASCADE
);

CREATE TABLE medication_records (
  id INTEGER PRIMARY KEY AUTOINCREMENT,
  cat_id INTEGER NOT NULL,
  medication_id INTEGER,
  medication_name_snapshot TEXT NOT NULL,
  dose_value REAL,
  dose_unit TEXT,
  route TEXT,
  status TEXT NOT NULL DEFAULT 'DONE' CHECK(status IN ('DONE','SKIPPED','PENDING')),
  recorded_at INTEGER NOT NULL,
  note TEXT,
  created_at INTEGER NOT NULL,
  FOREIGN KEY(cat_id) REFERENCES cats(id) ON DELETE CASCADE,
  FOREIGN KEY(medication_id) REFERENCES medications(id) ON DELETE SET NULL
);

CREATE TABLE mood_records (
  id INTEGER PRIMARY KEY AUTOINCREMENT,
  cat_id INTEGER NOT NULL,
  mood_level INTEGER, -- 1..5
  appetite_level TEXT,
  activity_level TEXT,
  symptoms_json TEXT,
  recorded_at INTEGER NOT NULL,
  note TEXT,
  created_at INTEGER NOT NULL,
  FOREIGN KEY(cat_id) REFERENCES cats(id) ON DELETE CASCADE,
  CHECK(mood_level IS NULL OR mood_level BETWEEN 1 AND 5)
);

CREATE TABLE environment_records (
  id INTEGER PRIMARY KEY AUTOINCREMENT,
  cat_id INTEGER NOT NULL,
  temperature_c REAL,
  humidity_pct REAL,
  source TEXT NOT NULL DEFAULT 'MANUAL',
  recorded_at INTEGER NOT NULL,
  note TEXT,
  created_at INTEGER NOT NULL,
  FOREIGN KEY(cat_id) REFERENCES cats(id) ON DELETE CASCADE,
  CHECK(humidity_pct IS NULL OR (humidity_pct >= 0 AND humidity_pct <= 100))
);

CREATE TABLE media_attachments (
  id INTEGER PRIMARY KEY AUTOINCREMENT,
  cat_id INTEGER NOT NULL,
  owner_type TEXT NOT NULL, -- FEEDING / WATER / LITTER / WEIGHT / MEDICATION / MOOD / ENVIRONMENT / DAILY
  owner_id INTEGER NOT NULL,
  original_path TEXT NOT NULL,
  thumbnail_path TEXT,
  mime_type TEXT,
  file_size_bytes INTEGER,
  caption TEXT,
  created_at INTEGER NOT NULL,
  FOREIGN KEY(cat_id) REFERENCES cats(id) ON DELETE CASCADE
);
-- owner_type + owner_id is a polymorphic relation: enforce deletion in repository transaction.

CREATE TABLE daily_notes (
  id INTEGER PRIMARY KEY AUTOINCREMENT,
  cat_id INTEGER NOT NULL,
  local_date TEXT NOT NULL, -- YYYY-MM-DD
  general_note TEXT,
  created_at INTEGER NOT NULL,
  updated_at INTEGER NOT NULL,
  UNIQUE(cat_id, local_date),
  FOREIGN KEY(cat_id) REFERENCES cats(id) ON DELETE CASCADE
);

CREATE TABLE medical_records (
  id INTEGER PRIMARY KEY AUTOINCREMENT,
  cat_id INTEGER NOT NULL,
  visit_at INTEGER NOT NULL,
  title TEXT NOT NULL,
  clinic TEXT,
  veterinarian TEXT,
  diagnosis TEXT,
  treatment TEXT,
  medications_text TEXT,
  follow_up_at INTEGER,
  note TEXT,
  created_at INTEGER NOT NULL,
  updated_at INTEGER NOT NULL,
  FOREIGN KEY(cat_id) REFERENCES cats(id) ON DELETE CASCADE
);

CREATE TABLE photo_records (
  id INTEGER PRIMARY KEY AUTOINCREMENT,
  cat_id INTEGER NOT NULL,
  recorded_at INTEGER NOT NULL,
  note TEXT,
  created_at INTEGER NOT NULL,
  updated_at INTEGER NOT NULL,
  FOREIGN KEY(cat_id) REFERENCES cats(id) ON DELETE CASCADE
);

CREATE TABLE reminders (
  id INTEGER PRIMARY KEY AUTOINCREMENT,
  cat_id INTEGER NOT NULL,
  reminder_type TEXT NOT NULL,
  title TEXT NOT NULL,
  detail TEXT,
  hour INTEGER NOT NULL,
  minute INTEGER NOT NULL,
  weekdays_mask INTEGER NOT NULL DEFAULT 127,
  enabled INTEGER NOT NULL DEFAULT 1,
  created_at INTEGER NOT NULL,
  FOREIGN KEY(cat_id) REFERENCES cats(id) ON DELETE CASCADE
);

CREATE INDEX idx_feeding_cat_time ON feeding_records(cat_id, recorded_at);
CREATE INDEX idx_water_cat_time ON water_records(cat_id, recorded_at);
CREATE INDEX idx_litter_cat_time ON litter_records(cat_id, recorded_at);
CREATE INDEX idx_weight_cat_time ON weight_records(cat_id, recorded_at);
CREATE INDEX idx_medicine_cat_time ON medication_records(cat_id, recorded_at);
CREATE INDEX idx_mood_cat_time ON mood_records(cat_id, recorded_at);
CREATE INDEX idx_environment_cat_time ON environment_records(cat_id, recorded_at);
CREATE INDEX idx_media_owner ON media_attachments(owner_type, owner_id);
CREATE INDEX idx_medical_cat_time ON medical_records(cat_id, visit_at);
CREATE INDEX idx_photo_cat_time ON photo_records(cat_id, recorded_at);
