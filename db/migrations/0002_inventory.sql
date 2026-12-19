CREATE TABLE IF NOT EXISTS inventory_items (
  id INTEGER GENERATED ALWAYS AS IDENTITY PRIMARY KEY,
  name VARCHAR(120) NOT NULL CHECK (btrim(name) <> ''),
  sku VARCHAR(60) NOT NULL UNIQUE CHECK (btrim(sku) <> ''),
  unit VARCHAR(20) NOT NULL CHECK (btrim(unit) <> ''),
  reorder_point NUMERIC(12,3) NOT NULL DEFAULT 0 CHECK (reorder_point >= 0),
  notes VARCHAR(2000) NOT NULL DEFAULT '',
  created_at TIMESTAMPTZ NOT NULL DEFAULT NOW(),
  deleted_at TIMESTAMPTZ
);

CREATE TABLE IF NOT EXISTS inventory_movements (
  id INTEGER GENERATED ALWAYS AS IDENTITY PRIMARY KEY,
  item_id INTEGER NOT NULL REFERENCES inventory_items(id),
  occurred_at TIMESTAMPTZ NOT NULL,
  quantity NUMERIC(12,3) NOT NULL CHECK (quantity <> 0),
  reason VARCHAR(300) NOT NULL CHECK (btrim(reason) <> ''),
  recorder VARCHAR(80) NOT NULL CHECK (btrim(recorder) <> ''),
  created_at TIMESTAMPTZ NOT NULL DEFAULT NOW()
);

CREATE INDEX IF NOT EXISTS inventory_movements_item_id_idx ON inventory_movements(item_id);
CREATE INDEX IF NOT EXISTS inventory_movements_occurred_at_idx ON inventory_movements(occurred_at DESC, id DESC);

-- Only rows created by this migration receive opening stock. Reapplying it does
-- not duplicate stock or recreate deleted sample items (deletion is logical).
WITH seeded AS (
  INSERT INTO inventory_items (name, sku, unit, reorder_point, notes)
  SELECT * FROM (VALUES
    (U&'\30B3\30D4\30FC\7528\7D19 A4', 'OFF-001', U&'\518A', 10, U&'\5171\7528\68DA\306E\4E0A\6BB5\306B\4FDD\7BA1'),
    (U&'\30DC\30FC\30EB\30DA\30F3 \9ED2', 'OFF-002', U&'\672C', 20, U&'\6765\5BA2\7528\306B\3082\4F7F\7528'),
    (U&'\68B1\5305\30C6\30FC\30D7', 'PKG-001', U&'\5DFB', 5, U&'\767A\9001\4F5C\696D\7528')
  ) AS examples(name, sku, unit, reorder_point, notes)
  WHERE NOT EXISTS (SELECT 1 FROM inventory_items)
  ON CONFLICT (sku) DO NOTHING
  RETURNING id, sku
)
INSERT INTO inventory_movements (item_id, occurred_at, quantity, reason, recorder)
SELECT id, NOW(), CASE sku WHEN 'OFF-001' THEN 24 WHEN 'OFF-002' THEN 8 ELSE 12 END,
       U&'\958B\59CB\6642\306E\68DA\5378', U&'\7DCF\52D9\62C5\5F53'
FROM seeded;
