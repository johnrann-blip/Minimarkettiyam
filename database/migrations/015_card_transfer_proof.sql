-- Additive payment workflow fields for existing installations.
ALTER TABLE orders
  ADD COLUMN IF NOT EXISTS payment_method VARCHAR(30) NOT NULL DEFAULT 'card_to_card',
  ADD COLUMN IF NOT EXISTS payment_status VARCHAR(30) NOT NULL DEFAULT 'unverified',
  ADD COLUMN IF NOT EXISTS payment_receipt_reference VARCHAR(100),
  ADD COLUMN IF NOT EXISTS payment_receipt_note TEXT NOT NULL DEFAULT '',
  ADD COLUMN IF NOT EXISTS payment_submitted_at TIMESTAMPTZ;

UPDATE orders SET payment_method='card_to_card'
WHERE payment_method IS NULL OR BTRIM(payment_method)='';

UPDATE orders SET payment_status='unverified'
WHERE payment_status IS NULL OR BTRIM(payment_status)='';

ALTER TABLE orders
  ALTER COLUMN payment_method SET DEFAULT 'card_to_card',
  ALTER COLUMN payment_method SET NOT NULL,
  ALTER COLUMN payment_status SET DEFAULT 'unverified',
  ALTER COLUMN payment_status SET NOT NULL;

CREATE INDEX IF NOT EXISTS idx_orders_payment_status_submitted
  ON orders(payment_status, payment_submitted_at DESC);
