-- Next.js Dashboard initial schema.
-- Apply this migration once to a new PostgreSQL database, then run scripts/seed.sql.
CREATE TABLE IF NOT EXISTS users (
  id UUID PRIMARY KEY,
  name TEXT NOT NULL,
  email TEXT UNIQUE NOT NULL,
  password TEXT NOT NULL
);

CREATE TABLE IF NOT EXISTS customers (
  id UUID PRIMARY KEY,
  name TEXT NOT NULL,
  email TEXT UNIQUE NOT NULL,
  image_url TEXT NOT NULL
);

CREATE TABLE IF NOT EXISTS invoices (
  id UUID PRIMARY KEY DEFAULT gen_random_uuid(),
  customer_id UUID NOT NULL REFERENCES customers(id) ON DELETE RESTRICT,
  amount INTEGER NOT NULL CHECK (amount >= 0),
  status TEXT NOT NULL CHECK (status IN ('pending', 'paid')),
  date DATE NOT NULL
);

CREATE TABLE IF NOT EXISTS revenue (
  month TEXT PRIMARY KEY,
  revenue INTEGER NOT NULL CHECK (revenue >= 0)
);

CREATE INDEX IF NOT EXISTS invoices_date_idx ON invoices (date DESC);
CREATE INDEX IF NOT EXISTS invoices_customer_idx ON invoices (customer_id);
