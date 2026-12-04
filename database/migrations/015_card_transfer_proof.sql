-- Additive payment workflow fields for existing installations.
ALTER TABLE orders
  ADD COLUMN IF NOT EXISTS payment_method VARCHAR(30) NOT NULL DEFAULT 'card_to_card',
  ADD COLUMN IF NOT EXISTS payment_status VARCHAR(30) NOT NULL DEFAULT 'unverified',
  ADD COLUMN IF NOT EXISTS payment_receipt_reference VARCHAR(100),
  ADD COLUMN IF NOT EXISTS payment_receipt_note TEXT NOT NULL DEFAULT '',
  ADD COLUMN IF NOT EXISTS payment_submitted_at TIMESTAMPTZ;

CREATE INDEX IF NOT EXISTS idx_orders_payment_status_submitted
  ON orders(payment_status, payment_submitted_at DESC);
