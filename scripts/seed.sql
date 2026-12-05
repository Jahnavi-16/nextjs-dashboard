-- Demo data for local development only.
-- Create a bcrypt password hash locally; do not commit a real password.
-- Example: node -e "console.log(require('bcryptjs').hashSync('change-me', 10))"
-- INSERT INTO users (id, name, email, password)
-- VALUES ('410544b2-4001-4271-9855-fec4b6a6442a', 'Demo User', 'demo@example.com', '<bcrypt-hash>');

INSERT INTO customers (id, name, email, image_url) VALUES
  ('d6e15727-9fe1-4961-8c5b-ea44a9bd81aa', 'Evil Rabbit', 'evil@rabbit.com', '/customers/evil-rabbit.png'),
  ('3958dc9e-712f-4377-85e9-fec4b6a6442a', 'Delba de Oliveira', 'delba@oliveira.com', '/customers/delba-de-oliveira.png'),
  ('3958dc9e-742f-4377-85e9-fec4b6a6442a', 'Lee Robinson', 'lee@robinson.com', '/customers/lee-robinson.png'),
  ('76d65c26-f784-44a2-ac19-586678f7c2f2', 'Michael Novotny', 'michael@novotny.com', '/customers/michael-novotny.png')
ON CONFLICT (id) DO NOTHING;

INSERT INTO revenue (month, revenue) VALUES
  ('Jan', 2000), ('Feb', 1800), ('Mar', 2200), ('Apr', 2500),
  ('May', 2300), ('Jun', 3200), ('Jul', 3500), ('Aug', 3700),
  ('Sep', 2500), ('Oct', 2800), ('Nov', 3000), ('Dec', 4800)
ON CONFLICT (month) DO NOTHING;
