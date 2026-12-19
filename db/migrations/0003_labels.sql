-- Set Japanese table and column labels for the Data tab.
COMMENT ON TABLE inventory_items IS U&'\54C1\76EE';
COMMENT ON COLUMN inventory_items.id IS U&'\756A\53F7';
COMMENT ON COLUMN inventory_items.name IS U&'\54C1\540D';
COMMENT ON COLUMN inventory_items.sku IS U&'\54C1\756A';
COMMENT ON COLUMN inventory_items.unit IS U&'\5358\4F4D';
COMMENT ON COLUMN inventory_items.reorder_point IS U&'\767A\6CE8\70B9';
COMMENT ON COLUMN inventory_items.notes IS U&'@long \30E1\30E2';
COMMENT ON COLUMN inventory_items.created_at IS U&'\767B\9332\65E5\6642';
COMMENT ON COLUMN inventory_items.deleted_at IS '@hidden';

COMMENT ON TABLE inventory_movements IS U&'\5165\51FA\5EAB';
COMMENT ON COLUMN inventory_movements.id IS U&'\756A\53F7';
COMMENT ON COLUMN inventory_movements.item_id IS U&'\54C1\76EE';
COMMENT ON COLUMN inventory_movements.occurred_at IS U&'\65E5\6642';
COMMENT ON COLUMN inventory_movements.quantity IS U&'\6570\91CF';
COMMENT ON COLUMN inventory_movements.reason IS U&'\7406\7531';
COMMENT ON COLUMN inventory_movements.recorder IS U&'\8A18\9332\8005';
COMMENT ON COLUMN inventory_movements.created_at IS U&'\767B\9332\65E5\6642';
