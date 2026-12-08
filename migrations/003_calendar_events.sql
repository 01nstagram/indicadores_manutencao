CREATE TABLE calendar_events (
  id text NOT NULL,
  owner_id uuid NOT NULL REFERENCES app_users(id) ON DELETE CASCADE,
  event_date date NOT NULL,
  title text NOT NULL,
  created_at timestamptz NOT NULL DEFAULT now(),
  updated_at timestamptz NOT NULL DEFAULT now(),
  CONSTRAINT calendar_events_owner_id_unique PRIMARY KEY (owner_id, id),
  CONSTRAINT calendar_events_title_length CHECK (length(title) BETWEEN 1 AND 300)
);
CREATE INDEX calendar_events_owner_date_idx
  ON calendar_events (owner_id, event_date, title);
