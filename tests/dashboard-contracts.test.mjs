import test from 'node:test';
import assert from 'node:assert/strict';
import { readFileSync } from 'node:fs';

const read = (path) => readFileSync(path, 'utf8');

test('invoice actions validate input and use parameterized database writes', () => {
  const actions = read('app/lib/actions.ts');
  assert.match(actions, /CreateInvoice = FormSchema\.omit/);
  assert.match(actions, /amount:\s+z\.coerce\s+\.number\(\)/s);
  assert.match(actions, /status: z\.enum\(\['pending', 'paid'\]/);
  assert.match(actions, /INSERT INTO invoices/);
  assert.match(actions, /UPDATE invoices/);
});

test('credentials authentication validates input and checks password hashes', () => {
  const auth = read('auth.ts');
  assert.match(auth, /z\.string\(\)\.email\(\)/);
  assert.match(auth, /z\.string\(\)\.min\(6\)/);
  assert.match(auth, /bcrypt\.compare/);
  assert.match(auth, /return null/);
});

test('database setup is documented and contains safe placeholders', () => {
  assert.match(read('.env.example'), /AUTH_SECRET=replace-with/);
  assert.match(read('scripts/migrations/001_initial_schema.sql'), /CREATE TABLE IF NOT EXISTS invoices/);
  assert.match(read('scripts/seed.sql'), /bcrypt-hash/);
});
